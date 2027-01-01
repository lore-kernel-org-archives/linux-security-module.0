Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770051;
	b=He4eWdBi2LG603piHqGlRrdc1dCcStuFbCzA+h8qwaFEC0cNLeQcXXGkowK0QkFlOphY
	 MSi4kO0G5VoU9BpVdwoCRehvfOaQkLI4CQ61ZusESMiBBdGzyZN8qO6+QbRqXMpePoK00
	 Gt+CavOoUroX/kTCjtpXOE8y0gKMshAKi4GchwPmyEqneWYmBEOZhevm6DriFG+N8xXC+
	 Q846fukQ6ywwznygI9dHR1SFcMSbL+yCIAkL/wAM0g7jf+Bs2JCdYAmWI53NXjw92v7dn
	 k6RJ287eTQuJiJkLz5hnXygrl3zT4YGnqCNBF9zu1b0/lqG6XX8Ux0Ske/E2drgq5rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770051;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=kEGz6ZID++xZSpcOz/TNjYMM0VkGHKc7XfkC+78VMqk=;
	b=KsqaYdW5o0aRKLDSXg/FDt+T+XbcIkZ8Cn/fNbqnmrqispqfoAZowOL86PyHKk6cwfwU
	 msCuzbM7ZtLTqfhtrYe1MZvWRh3kYKsSWmHR2NqLAR7pVPXHtSUxvPZVzHCoKmdr2Cs9A
	 SKWfcMoRS5Ojc0ZTeE5Z/jfpk/FXh7jGx6+Y3uv2zGv4/bwlO9QymrEfmJAndNbY3PLOE
	 kgpMgVHLnKhvOX3wH4DxiCfQZnRBqAmIjLykm/TqCfTMlX6eMpvWUUGbjPrO8ds9HhZyM
	 0YGELywMmoOfMLax0i5q38amqxn/6I3CsJnJgwAkMozwgGRYWvwi6WdADM8LVJwczSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70629606A683
	for <linux-security-module@vger.kernel.org>; Fri,  1 Jan 2027 02:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70629606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-58602f55a18so3284463b6e.0
        for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 18:20:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798770050; x=1799374850;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kEGz6ZID++xZSpcOz/TNjYMM0VkGHKc7XfkC+78VMqk=;
        b=ABbFCIZg2sik6jiEBpKatkOWmDcWtgEBs576+ToPn5RJimk31PYGj1XOBnJsCZdV3L
         5iIXHbIim1jR3Q8rJ4y8sdcJi4hbmdUn2m5bOu0+hPfrjSQyDbDlMfD7d8uwxBwFpbqc
         0vJdSqCRVyq4MmVnjroLCueLyYSVQ2TFnj6VUngPBuKCk0oj3rE0Z+tv7lg1SEkkU9hK
         5POVAlx5Xv+22dmpcQQWUW8nZo5f1Br22yypOlJFUQdwl99/VUTRD90a3cf7yVkQpQLR
         NwBmQh9NYlPxDmiOEZ1NiAD24KFcEDEbBOypRqBvvo6ex4ys841ctWRlX7MZib228oOK
         6DrQ==
X-Forwarded-Encrypted: i=1; AL+hErEvY2bMUDjTCND92oclroy5HzotmV+0de1O0Kw2/K/No4r82WSVKIC7JY536GFdAu6YsfKyHcdl28FXuPp59UAfBpMPM9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrJbSPHDuACLLIDEwOxephJ1/TlWmQccmTIaAo+peU7aHu5rBA
	0L1jPdbt/n9aUEF+ykviORVIhlcIPfxKJzHm2eOq9YjUO+CM3AG3ivHnZPifn8IgmpgpQYvU3nr
	lUK7FHxb7ilrvnfijBXn3CPKfGpvizVbYttA8AGgCNQTXOJeCD1JllCA88FY=
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1a25:b0:595:972d:4f3 with SMTP id
 5614622812f47-595972d0c92mr9696380b6e.1.1798770050470; Thu, 31 Dec 2026
 18:20:50 -0800 (PST)
Date: Thu, 31 Dec 2026 18:20:50 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b370d82.c414113d.21e78.1374.GAE@google.com>
Subject: [syzbot] [erofs?] memory leak in prepare_creds (8)
From: syzbot <syzbot+77e62b4a65499623a9e7@syzkaller.appspotmail.com>
To: brauner@kernel.org, chao@kernel.org, gscrivan@redhat.com, jack@suse.cz, 
	linux-erofs@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, paul@paul-moore.com, sergeh@kernel.org, 
	syzkaller-bugs@googlegroups.com, xiang@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=15300383580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=4f1796844377b032
dashboard link: https://syzkaller.appspot.com/bug?extid=77e62b4a65499623a9e7
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=14dae5e9580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/a022563ec3e0/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/affe5d663df0/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/92b6b7fcc5d5/bzImage-a79543c1.xz

The issue was bisected by AI to:

commit 058884d234889bac5f71f77bc317adf7868a0f6d
Author: Giuseppe Scrivano <gscrivan@redhat.com>
Date:   Tue Aug 4 05:58:42 2026 +0000

    erofs: accept source file descriptor via fsconfig

reasoning:      https://syzkaller.appspot.com/ai_job?id=c824acfa-5c33-41ab-8205-a3d05a0a9913

AI-generated root cause summary:
In `fs/erofs/super.c`, `erofs_fc_parse_source()` accepts `FSCONFIG_SET_FD`
(`fs_value_is_file`) for the `"source"` mount parameter and unconditionally
steals the `struct file` reference into `sbi->dif0.file` without checking
`CONFIG_EROFS_FS_BACKED_BY_FILE` or validating the file (e.g., via
`file_check_backing()` or rejecting pseudo-filesystem / `[fscontext]` files),
deferring those checks until `erofs_fc_get_tree()`. When a caller sets an erofs
`fs_context`'s `"source"` fd to its own `[fscontext]` fd (or forms a cycle
between two `[fscontext]` fds), a permanent reference cycle is created:
`file->private_data` -> `fs_context->s_fs_info` -> `erofs_sb_info->dif0.file` ->
`file`. Because closing the fd never drops `file->f_count` to zero,
`fscontext_release()` / `put_fs_context()` / `erofs_fc_free()` never run,
permanently leaking the `struct file`, `fs_context`, `erofs_sb_info`,
`erofs_dev_context`, `fc_log`, `fc->source`, and referenced `cred` / LSM blob /
namespaces. The `"device"` parameter (`Opt_device`) in `erofs_fc_parse_param()`
has the same flaw, checking only `FMODE_READ` (which `[fscontext]` satisfies via
`O_RDWR`) before storing `param->file` in `dif->file`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=77e62b4a65499623a9e7

AI patch candidate, your feedback is welcome:
erofs: validate backing files before storing them
https://lore.kernel.org/all/0ba5f05b-0d78-4e92-b7b6-a31a244d5f84@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+77e62b4a65499623a9e7@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 058884d23488 ("erofs: accept source file descriptor via fsconfig")

2026/12/27 22:37:13 executed programs: 82
2026/12/27 22:37:19 executed programs: 96
2026/12/27 22:37:26 executed programs: 110
2026/12/27 22:37:32 executed programs: 124
BUG: memory leak
unreferenced object 0xffff88810354b3c0 (size 184):
  comm "syz-executor", pid 5799, jiffies 4294941766
  hex dump (first 32 bytes):
    02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc 3ca50189):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    kmem_cache_alloc_noprof+0x2dd/0x3f0 mm/slub.c:5107
    prepare_creds+0x22/0x570 kernel/cred.c:186
    copy_creds+0x44/0x290 kernel/cred.c:287
    copy_process+0xe2a/0x3030 kernel/fork.c:2208
    kernel_clone+0x101/0x710 kernel/fork.c:2837
    __do_sys_clone+0x7f/0xb0 kernel/fork.c:2979
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff888127218200 (size 32):
  comm "syz-executor", pid 5799, jiffies 4294941766
  hex dump (first 32 bytes):
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
    f8 b0 0a 00 81 88 ff ff 00 00 00 00 00 00 00 00  ................
  backtrace (crc 3ed76659):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    __do_kmalloc_node mm/slub.c:5600 [inline]
    __kmalloc_noprof+0x352/0x520 mm/slub.c:5626
    _kmalloc_noprof include/linux/slab.h:988 [inline]
    _kzalloc_noprof include/linux/slab.h:1305 [inline]
    lsm_blob_alloc+0x4d/0x80 security/security.c:219
    lsm_cred_alloc security/security.c:236 [inline]
    security_prepare_creds+0x2d/0x290 security/security.c:2921
    prepare_creds+0x317/0x570 kernel/cred.c:216
    copy_creds+0x44/0x290 kernel/cred.c:287
    copy_process+0xe2a/0x3030 kernel/fork.c:2208
    kernel_clone+0x101/0x710 kernel/fork.c:2837
    __do_sys_clone+0x7f/0xb0 kernel/fork.c:2979
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff888128df3b40 (size 192):
  comm "syz.0.17", pid 5986, jiffies 4294941767
  hex dump (first 32 bytes):
    80 4a bf 85 ff ff ff ff 00 00 00 00 00 00 00 00  .J..............
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc 141bad35):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    __kmalloc_cache_noprof+0x2e1/0x3f0 mm/slub.c:5746
    _kmalloc_noprof include/linux/slab.h:984 [inline]
    _kzalloc_noprof include/linux/slab.h:1305 [inline]
    alloc_fs_context+0x38/0x4a0 fs/fs_context.c:267
    __do_sys_fsopen fs/fsopen.c:145 [inline]
    __se_sys_fsopen fs/fsopen.c:121 [inline]
    __x64_sys_fsopen+0xe1/0x200 fs/fsopen.c:121
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff888129fcdc00 (size 512):
  comm "syz.0.17", pid 5986, jiffies 4294941767
  hex dump (first 32 bytes):
    80 0a 28 13 81 88 ff ff 00 00 00 00 00 00 00 00  ..(.............
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc f161a594):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    __kmalloc_cache_noprof+0x2e1/0x3f0 mm/slub.c:5746
    _kmalloc_noprof include/linux/slab.h:984 [inline]
    _kzalloc_noprof include/linux/slab.h:1305 [inline]
    erofs_init_fs_context+0x26/0x120 fs/erofs/super.c:1005
    alloc_fs_context+0x1c4/0x4a0 fs/fs_context.c:295
    __do_sys_fsopen fs/fsopen.c:145 [inline]
    __se_sys_fsopen fs/fsopen.c:121 [inline]
    __x64_sys_fsopen+0xe1/0x200 fs/fsopen.c:121
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff88812a576980 (size 64):
  comm "syz.0.17", pid 5986, jiffies 4294941767
  hex dump (first 32 bytes):
    00 00 00 00 04 00 00 01 00 00 00 00 00 00 00 00  ................
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc 8506e4da):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    __kmalloc_cache_noprof+0x2e1/0x3f0 mm/slub.c:5746
    _kmalloc_noprof include/linux/slab.h:984 [inline]
    _kzalloc_noprof include/linux/slab.h:1305 [inline]
    erofs_init_fs_context+0x4d/0x120 fs/erofs/super.c:1009
    alloc_fs_context+0x1c4/0x4a0 fs/fs_context.c:295
    __do_sys_fsopen fs/fsopen.c:145 [inline]
    __se_sys_fsopen fs/fsopen.c:121 [inline]
    __x64_sys_fsopen+0xe1/0x200 fs/fsopen.c:121
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff88812a4918a0 (size 96):
  comm "syz.0.17", pid 5986, jiffies 4294941767
  hex dump (first 32 bytes):
    01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc df068dc2):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    __kmalloc_cache_noprof+0x2e1/0x3f0 mm/slub.c:5746
    _kmalloc_noprof include/linux/slab.h:984 [inline]
    _kzalloc_noprof include/linux/slab.h:1305 [inline]
    fscontext_alloc_log fs/fsopen.c:106 [inline]
    __do_sys_fsopen fs/fsopen.c:152 [inline]
    __se_sys_fsopen fs/fsopen.c:121 [inline]
    __x64_sys_fsopen+0x12a/0x200 fs/fsopen.c:121
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff888113280a80 (size 176):
  comm "syz.0.17", pid 5986, jiffies 4294941767
  hex dump (first 32 bytes):
    00 00 00 00 03 00 0a 02 e0 60 a8 85 ff ff ff ff  .........`......
    80 4c 4c 00 81 88 ff ff 40 3b df 28 81 88 ff ff  .LL.....@;.(....
  backtrace (crc 5ff20c1c):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    kmem_cache_alloc_noprof+0x2dd/0x3f0 mm/slub.c:5107
    alloc_empty_file+0x57/0x180 fs/file_table.c:262
    alloc_file fs/file_table.c:396 [inline]
    alloc_file_pseudo+0xd3/0x180 fs/file_table.c:427
    __anon_inode_getfile+0xce/0x190 fs/anon_inodes.c:164
    __anon_inode_getfd fs/anon_inodes.c:281 [inline]
    anon_inode_getfd+0x68/0xc0 fs/anon_inodes.c:305
    fscontext_create_fd fs/fsopen.c:97 [inline]
    __do_sys_fsopen fs/fsopen.c:156 [inline]
    __se_sys_fsopen fs/fsopen.c:121 [inline]
    __x64_sys_fsopen+0x170/0x200 fs/fsopen.c:121
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

connection error: failed to recv *flatrpc.ExecutorMessageRawT: read tcp 127.0.0.1:45543->127.0.0.1:45556: read: connection reset by peer


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
