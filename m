Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935094;
	b=oIb2q4OP1wH5YQ+AV6v0XgyNN0IdBYUHjsKVMf/eWakPdAd9A8q0oOMLHxmnkoyKQtya
	 U5d0KHxz69Nz4yvcuHLPXFhOT84UefMIKf/1vqWzYnG4ZaTwv3yw/ulu7xtyQXEXiCIBs
	 xmuGgmmULTCwnA1ajgIG/UO3/0vVeuzNMj0GHs3gZw8uYts3mrwB1U+rduSUkmAN19wgT
	 UOoqaPkeT8gsqbgzdhDtms0whoTTtA1zpk2+ymdZhEmVH066433Y6P1Yci4CM27ILAeoN
	 LFjGdnYthu8yxv/0yCkuvJPWTuvsga00uDq81Y0jCSLKSifs+clD+F89gRsTWWItz2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935094;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=dPrPrWreeGgUQs8sRo2LDh4ca1geKpGUgMDkRr642hk=;
	b=MDDB8QJQTMkwlZZRnkwDjIjf/A60tGYhTYnQaLSGQLqJQiYx1ZQAoWJsKAM9wYcOw+Wp
	 IefczJTAmrCRXVP2uOtVJxLUP7NmKD+RmDyTXULo6pd9NsmPjvXPYWFeJgW8DIdCmn1Dw
	 eNrinawgNXnjWKs040OtAmXUmrjvlFX4oe7mW7FOcx/VnJ64iYAfpZLbjxFSeJofuC7cq
	 Q7d+8HTs4V6qK9bavmSDTSOg22ifaTC6QwNe8Gwmt48EayCDyd2C8AO66hbOToAFj5ajZ
	 n9gp/rOwiWVVq/lrTdI8vo06jMw67d9W3yPCeQfWL4nGDZriBaK/gG3bvrsBL6IaKVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB86606A33B
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 10:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB86606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-539edfadfa9so116841b6e.0
        for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 02:24:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935092; x=1798539892;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dPrPrWreeGgUQs8sRo2LDh4ca1geKpGUgMDkRr642hk=;
        b=dcs4efgMjRlo9wWj/2MuKJsDvIhWXnh5QItROQNfCk2ZbVJ4esvBW4dyuASxgwPxJv
         AtFKacWn0crgzaLD3k5/Mn4lQVb97+JCgHB0bmX7yhJUnr/V0F7f/GDmWIFukq7qFgsb
         VDYABNFV8vrKb1l6KQnzpN6v1ba/AsLcjfZuEvI8lEndgm7uVp+sSitIy1oQZxPfABzy
         9XQOjNIy49nVy0NldnPgFd5z8lvf5QmC2fPVTThzK2MvJdq+jRopAThshRXNuo6ynCo7
         Z5ABMeceluge/4kTAfQDnrAkohGfLyKwuufY0YNJaaW6a/Iemp7gHdKeeywInneONxYE
         fT4g==
X-Forwarded-Encrypted: i=1; AL+hErFnnsvFU6fBWT9zuLsV5gN5Xbhdd715rR5V8jNHLPhR0JybYmFwC8lUR7e/YKHGiQoGC0QWvD1kGK12CnzwU1lrmZV7npU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZzWv39cemx5q/jUcvcLYgPOKnnuzRI4Uwmlx3P9CK8k0Ew9Pz
	rl83GiTNH8xa6HL66MgQLaV8OgyOdm+a6JZs8VAxXPgXN+OhNdza3iecmXCCOrAua0rl9wz7Eca
	CNwfxBghJD06fNQb5mciHBtbMe7dsz0Pm2A8or+QbVb+xgdhl+sSivM+i54E=
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2389:b0:586:dfbe:4c69 with SMTP id
 5614622812f47-589a3444d81mr1320619b6e.49.1797935092636; Tue, 22 Dec 2026
 02:24:52 -0800 (PST)
Date: Tue, 22 Dec 2026 02:24:52 -0800
In-Reply-To: <6ac1be3e.9ad129c8.3858c0.0025.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2a4ff4.17e21be8.380889.036e.GAE@google.com>
Subject: Re: [syzbot] [jfs] general protection fault in smack_inode_permission (4)
From: syzbot <syzbot+fc1d5d9a7ebabbc27458@syzkaller.appspotmail.com>
To: casey@schaufler-ca.com, jfs-discussion@lists.sourceforge.net, 
	jmorris@namei.org, khalid.masum.92@gmail.com, khalid.swe@diu.edu.bd, 
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org, 
	paul@paul-moore.com, serge@hallyn.com, shaggy@kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    f0457033b41d Merge tag 'wq-for-7.5' of git://git.kernel.or..
git tree:       upstream
console+strace: https://syzkaller.appspot.com/x/log.txt?x=110d1773580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=2f0c2147ee4eca88
dashboard link: https://syzkaller.appspot.com/bug?extid=fc1d5d9a7ebabbc27458
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=16c99f9b580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=10b499e9580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/644c09f34fe9/disk-f0457033.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/3e129a4c1ca4/vmlinux-f0457033.xz
kernel image: https://storage.googleapis.com/syzbot-assets/074200334797/bzImage-f0457033.xz
mounted in repro: https://storage.googleapis.com/syzbot-assets/94b152435c08/mount_0.gz
  fsck result: failed (log: https://syzkaller.appspot.com/x/fsck.log?x=1246fe4b580000)

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+fc1d5d9a7ebabbc27458@syzkaller.appspotmail.com

ERROR: (device loop0): jfs_readdir: JFS:Dtree error: ino = 2, bn=0, index = 3
ERROR: (device loop0): remounting filesystem as read-only
non-latin1 character 0xffff found in JFS file name
mount with iocharset=utf8 to access
ERROR: (device loop0): jfs_readdir: JFS:Dtree error: ino = 2, bn=0, index = 5
ERROR: (device loop0): jfs_readdir: JFS:Dtree error: ino = 2, bn=0, index = 6
ERROR: (device loop0): jfs_readdir: JFS:Dtree error: ino = 2, bn=0, index = 7
Oops: general protection fault, probably for non-canonical address 0xdffffc0185a7849d: 0000 [#1] SMP KASAN PTI
KASAN: probably user-memory-access in range [0x0000000c2d3c24e8-0x0000000c2d3c24ef]
CPU: 1 UID: 0 PID: 5627 Comm: syz-executor135 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:smk_of_inode security/smack/smack.h:411 [inline]
RIP: 0010:smack_inode_permission+0x265/0x320 security/smack/smack_lsm.c:1263
Code: 83 c5 38 4c 89 e8 48 c1 e8 03 80 3c 18 00 74 08 4c 89 ef e8 3d 85 a1 fd 44 8b 3d 16 bf 5f 09 4d 03 7d 00 4c 89 f8 48 c1 e8 03 <80> 3c 18 00 74 08 4c 89 ff e8 1d 85 a1 fd 49 8b 3f 44 89 f6 48 8d
RSP: 0018:ffffc90004ccf900 EFLAGS: 00010202
RAX: 0000000185a7849d RBX: dffffc0000000000 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000000000 RDI: ffffc90004ccf958
RBP: ffffc90004ccfa20 R08: ffffc90004ccf98f R09: 0000000000000000
R10: ffffc90004ccf960 R11: fffff52000999f32 R12: 1ffff92000999f24
R13: ffff888045d34810 R14: 0000000000000001 R15: 0000000c2d3c24e8
FS:  0000555588356400(0000) GS:ffff8881245d6000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00005555883677d8 CR3: 000000003f73a000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 security_inode_permission+0xff/0x310 security/security.c:1865
 lookup_inode_permission_may_exec fs/namei.c:703 [inline]
 may_lookup fs/namei.c:2012 [inline]
 link_path_walk+0xc9e/0x19a0 fs/namei.c:2654
 path_lookupat+0xe4/0x8c0 fs/namei.c:2876
 filename_lookup+0x265/0x5d0 fs/namei.c:2906
 user_path_at+0x40/0x160 fs/namei.c:3705
 ksys_umount fs/namespace.c:2257 [inline]
 __do_sys_umount fs/namespace.c:2265 [inline]
 __se_sys_umount fs/namespace.c:2263 [inline]
 __x64_sys_umount+0xf6/0x170 fs/namespace.c:2263
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f292f07d1d7
Code: bf 41 4d 56 53 b8 9d 00 00 00 0f 05 83 f8 ea 75 a2 c7 05 b4 78 09 00 00 00 00 00 eb 96 e8 81 05 00 00 90 b8 a6 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 01 c3 48 c7 c2 d8 ff ff ff f7 d8 64 89 02 b8
RSP: 002b:00007ffdaa5a9a88 EFLAGS: 00000206 ORIG_RAX: 00000000000000a6
RAX: ffffffffffffffda RBX: 0000000000000000 RCX: 00007f292f07d1d7
RDX: 0000000000000000 RSI: 0000000000000009 RDI: 00007ffdaa5a9b40
RBP: 00007ffdaa5a9b40 R08: 00007ffdaa5aab40 R09: 00000000ffffffff
R10: 0000000000000000 R11: 0000000000000206 R12: 00007ffdaa5aac30
R13: 000055558835f7a0 R14: 0000000000000001 R15: 431bde82d7b634db
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:smk_of_inode security/smack/smack.h:411 [inline]
RIP: 0010:smack_inode_permission+0x265/0x320 security/smack/smack_lsm.c:1263
Code: 83 c5 38 4c 89 e8 48 c1 e8 03 80 3c 18 00 74 08 4c 89 ef e8 3d 85 a1 fd 44 8b 3d 16 bf 5f 09 4d 03 7d 00 4c 89 f8 48 c1 e8 03 <80> 3c 18 00 74 08 4c 89 ff e8 1d 85 a1 fd 49 8b 3f 44 89 f6 48 8d
RSP: 0018:ffffc90004ccf900 EFLAGS: 00010202
RAX: 0000000185a7849d RBX: dffffc0000000000 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000000000 RDI: ffffc90004ccf958
RBP: ffffc90004ccfa20 R08: ffffc90004ccf98f R09: 0000000000000000
R10: ffffc90004ccf960 R11: fffff52000999f32 R12: 1ffff92000999f24
R13: ffff888045d34810 R14: 0000000000000001 R15: 0000000c2d3c24e8
FS:  0000555588356400(0000) GS:ffff8881245d6000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00005555883677d8 CR3: 000000003f73a000 CR4: 00000000003526f0
----------------
Code disassembly (best guess):
   0:	83 c5 38             	add    $0x38,%ebp
   3:	4c 89 e8             	mov    %r13,%rax
   6:	48 c1 e8 03          	shr    $0x3,%rax
   a:	80 3c 18 00          	cmpb   $0x0,(%rax,%rbx,1)
   e:	74 08                	je     0x18
  10:	4c 89 ef             	mov    %r13,%rdi
  13:	e8 3d 85 a1 fd       	call   0xfda18555
  18:	44 8b 3d 16 bf 5f 09 	mov    0x95fbf16(%rip),%r15d        # 0x95fbf35
  1f:	4d 03 7d 00          	add    0x0(%r13),%r15
  23:	4c 89 f8             	mov    %r15,%rax
  26:	48 c1 e8 03          	shr    $0x3,%rax
* 2a:	80 3c 18 00          	cmpb   $0x0,(%rax,%rbx,1) <-- trapping instruction
  2e:	74 08                	je     0x38
  30:	4c 89 ff             	mov    %r15,%rdi
  33:	e8 1d 85 a1 fd       	call   0xfda18555
  38:	49 8b 3f             	mov    (%r15),%rdi
  3b:	44 89 f6             	mov    %r14d,%esi
  3e:	48                   	rex.W
  3f:	8d                   	.byte 0x8d
