{{-- -------------------
     Rich Text Editor
     A small contenteditable editor with bold, italic, paragraph and
     emoji controls. Syncs its HTML into a hidden textarea so the
     surrounding form submits it like any other field.
     Usage: @include('manage.partials.rich-text-editor', ['name' => 'description', 'value' => $val('description')])
------------------- --}}
@php
    $name = $name ?? 'description';
    $value = $value ?? '';
    $editorId = $name . '-editor-' . uniqid();
@endphp

<div x-data="{
        emojiOpen: false,
        emojis: ['😀','😊','👍','🏠','🏡','🔑','📍','✅','⭐','📞'],
        exec(command, arg = null) {
            document.execCommand(command, false, arg);
            this.$refs.editor.focus();
            this.sync();
        },
        insertEmoji(emoji) {
            this.$refs.editor.focus();
            document.execCommand('insertText', false, emoji);
            this.emojiOpen = false;
            this.sync();
        },
        sync() {
            this.$refs.hidden.value = this.$refs.editor.innerHTML;
        }
    }"
    class="mb-4">

    <div class="flex items-center gap-1 border border-border border-b-0 rounded-t-xl px-2 py-1.5 bg-gray-50">
        <button type="button" @click="exec('bold')"
            class="w-8 h-8 rounded-lg flex items-center justify-center text-sm font-bold text-gray-600 hover:bg-gray-200 transition">
            <i class="fas fa-bold text-xs"></i>
        </button>
        <button type="button" @click="exec('italic')"
            class="w-8 h-8 rounded-lg flex items-center justify-center text-sm italic text-gray-600 hover:bg-gray-200 transition">
            <i class="fas fa-italic text-xs"></i>
        </button>
        <button type="button" @click="exec('formatBlock', 'p')"
            class="w-8 h-8 rounded-lg flex items-center justify-center text-gray-600 hover:bg-gray-200 transition">
            <i class="fas fa-paragraph text-xs"></i>
        </button>
        <div class="relative">
            <button type="button" @click="emojiOpen = !emojiOpen"
                class="w-8 h-8 rounded-lg flex items-center justify-center text-gray-600 hover:bg-gray-200 transition">
                <i class="fas fa-face-smile text-xs"></i>
            </button>
            <div x-show="emojiOpen" x-cloak @click.outside="emojiOpen = false"
                class="absolute z-20 top-9 left-0 bg-white border border-border rounded-xl shadow-lg p-2 flex flex-wrap gap-1 w-40">
                <template x-for="emoji in emojis" :key="emoji">
                    <button type="button" @click="insertEmoji(emoji)"
                        class="w-7 h-7 rounded-lg hover:bg-gray-100 transition text-base" x-text="emoji"></button>
                </template>
            </div>
        </div>
    </div>

    <div x-ref="editor" id="{{ $editorId }}" contenteditable="true" @input="sync()"
        class="w-full min-h-[9rem] rounded-b-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary"
        >{!! $value !!}</div>

    <textarea x-ref="hidden" name="{{ $name }}" class="hidden">{{ $value }}</textarea>
</div>
