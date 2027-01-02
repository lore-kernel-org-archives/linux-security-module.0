Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899541;
	b=AHvw58tGn9s2XtnKPN6Fxw0yjAyYcneODWMd2ESdxQ7t2lJcPGyMWXNVsVo+Pw4fD7Ul
	 /+hAH5kAbxKo9QrHByuFN2+O8N8a1CWtS/paBil9A9lFFYHQgLJyJBwDS66a9RkLdWC/e
	 B4kaF8gfEHsVjfo1/VLKWllhbCNKT+qsCtkgOf3Ru3aL6HkDjPpw1wjmUXzMVUcixL1sn
	 u003etnKG6XK4MQhvVtjhFACLt+FeBxRmgBKANlwoOMlJHqHLRRoAJpjC2HgZ/xo2veeB
	 OHXsd2tAZdhUqxOKeszPpvPylLVp9Jruq4aWDdP1Pf250mAG+A5Z1rgdEMSshWRsipQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Received:X-Forwarded-Encrypted:X-Received:
	 MIME-Version:Reply-To:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1gFsNMxledhHUxFg6XeBAKYWinC0PtV6KxTQRo9saRw=;
	b=AomNe9C9olPcw1lzAgj2d/o2oDhrnHDVA54JRxItzvs5XI3I/jYWD+FAvC4y1rIkvcss
	 shVwhz8fb6M4dbGaNB9LxoIMeJWTzpI/gWFqcJ2l019Md7+nk5St70Oo8/7tZYbZKGy94
	 6UzrLLuhytz/xfyKUBKY1lmkOWfUD7NMH7PvI9aPOnma6wz7aUSozD15d1FZilDSFo5zO
	 lF86OlM0ezIezMLEfkbNJHfCPcaEd8Ld+uVnnHjIY8wrBCox3NNy1jtqc2+qnVurdAduu
	 NZXUBGA+IkkOf0mrEq6CHbIuKFN3ebAgLOyMfnycaQLpxAp+4WVlTh50OqLrmKe3LxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=har.mn;
	spf=pass smtp.mailfrom=har.mn;
	dkim=pass header.d=har.mn header.i=@har.mn header.a=rsa-sha256 header.s=google header.b=SS0o8fRv;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F04A606A68D
	for <linux-security-module@vger.kernel.org>; Sat,  2 Jan 2027 14:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F04A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=har.mn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=har.mn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=har.mn header.i=@har.mn header.a=rsa-sha256 header.s=google header.b=SS0o8fRv
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-523fa40cc10so4902869fac.2
        for <linux-security-module@vger.kernel.org>; Sat, 02 Jan 2027 06:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=har.mn; s=google; t=1798899539; x=1799504339; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:reply-to:mime-version
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gFsNMxledhHUxFg6XeBAKYWinC0PtV6KxTQRo9saRw=;
        b=SS0o8fRvVF5vnn0UxFqTgpCWoJ64EH6IOvSsXxCAhy4tNHo4JeIqdZEeboeTBQ0Kmo
         wg3uzQCMqVcPoRila385COtTtl5fFX4T4FUCLIgG2jycDH22eU45f8pOj6nBD/7TWGig
         XzPKQv8ghFhW9kBU3L4dm+Vk2gVRgNy8g7VayDSKc8NgFIQ41psR18Eslhd4kWpgvxdv
         /uab1DQNsXili+zayK6vZgSvtTxdyzq1vzgeWDl9LOEik7zPaYkiPEoGyjy/SQIFdQcX
         AIB9SCXEWBrq2MjAgW/DpSdCFcPWs6FYF/E4U6DKH+hoLWP5IgdqRLJCc++lI3W1U9Wg
         wiGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899539; x=1799504339;
        h=content-type:cc:to:subject:message-id:date:reply-to:mime-version
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1gFsNMxledhHUxFg6XeBAKYWinC0PtV6KxTQRo9saRw=;
        b=BUVH46XhkyGXjI+0w+3/5TdYs/2XNCbGLjlcjgR0X2IUdVs4Nyd3ojuHauEujs3P0f
         sPfaBXCJ+f77diPtrWUF2rJZzLBfwkfLcB2u9rZu5Sy3BuUEBt69jxfAVuK6pVU1pjUM
         f5wPEoto/7E2hguz55YdxFmX1tchJizEWGqbx6iIWjFqZh+V3Iwtnn3HW8yvp5x8a7u/
         jbxg3kPhiNshwR7T4NwwRwMnXIgLIpWVCRiPXSqD+BwT5a1XRvuDFQRHZlMZJB6oPQc9
         Xzw/wGB6bI0uC966+h4oz7dBwBZXc7Phdc2vpvGD1/Qoksj6o67flEOWa7XjD0FADpmg
         rQqA==
X-Forwarded-Encrypted: i=1; AL+hErEImVlP+pN04/z8rWNNQa5R6tgiO5kQiPb8pu1J/wEGYoWYto7xx/1zg678/C/41XDpjh+O2H3MSvNpAsZEPMhFBnpOg5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyg2M6sVcdLJPHVVaLlaYw7PtwPUYOVBbFY7v6pWWH1zPV7F82
	17EyJjlrZmBTAPn8rTz9EUMf5Bn6VM3RESHpT1TTKbKqLXX7sFhi/pd/AugT2sFaWkCrH3tMoR+
	F9Vk=
X-Gm-Gg: AZFdTZfStolM3BsiLAmtDFY60kbB6iHAiGYza9ezgRkxT4UnqPIqR/lRpXcarTLwi5u
	+dub0GPuNM4w0fcYe9tCz/yvkdxA6FcF5RHMPw/vo0L2GSTF1xj+CYlYrespaS3cYXdfRRqjGcn
	pRtfen7eqc0rBKsk6CjoaqH30cfxrA0Wz3pjO0LeTxhb9zSPaedwHi8ccqET3SmIjxWzvCdwQds
	HgtNVFLf2zjLCcYqui9ziBfWV+BI8l3eo8/zT8d214hdOlGSZDFmYE1P+6p0mNANVo3pE5XijJl
	J8zjLrKywcqsuvHashkD+bdsIoiuK23wU1NdRSbT4pZyojZo5ArAumyU0AlQW95rASTR05OjMEZ
	QJWjlsYJGWa6Yzt8AwIvY2PZLs6SGoei8cM6g44RE+/bMDzhvCreu67dh1vFbsGRUVWh7zsB8+S
	bPMeGWzZTgASE/6pRgOqg7kr3nmFVNEyKEComiWv4lfAGGUvl4F1tM6+1ltNWqaium4n88yYQST
	2ZMjVD8vXkGLxVL3/rCM1Mr8JUu8n6GV5QejVeHcWfdwwR8yaeUT0LQv3fY9DHkXX1N4wKGFLlJ
	wKUrKWaQu8EllyhwFzLfN09x1RPS/5TWlrScxuEtXGDJu22UZ/O+i/CzO/pqmjic9RYnICMACQ=
	=
X-Received: by 2002:a05:6808:130a:b0:4d6:92b3:c1b7 with SMTP id 5614622812f47-589a3eaac96mr34873997b6e.58.1798899538802;
        Sat, 02 Jan 2027 06:18:58 -0800 (PST)
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com. [209.85.160.42])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585664aad72sm31566457b6e.8.2027.01.02.06.18.58
        for <linux-security-module@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 06:18:58 -0800 (PST)
From: Russell Harmon <russ@har.mn>
X-Google-Original-From: Russell Harmon <rus@har.mn>
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-48ed0b68895so6340253fac.1
        for <linux-security-module@vger.kernel.org>; Sat, 02 Jan 2027 06:18:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHZ8q33fzUdQPu88jw0qR732miP678S67kbMPcIBUDVW2+m/uLAwprxqonXcHnIvb9/ELccmgUhBJg3Btg+d9UDtTpZ7XU=@vger.kernel.org
X-Received: by 2002:a05:6808:6ec9:b0:4e5:a74e:d6c0 with SMTP id
 5614622812f47-589a40ad4f1mr32196943b6e.64.1798899538174; Sat, 02 Jan 2027
 06:18:58 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Reply-To: russ@har.mn
Date: Sat, 2 Jan 2027 06:18:32 -0800
X-Gmail-Original-Message-ID: <CA+zrezQM5EKJnGGt_tBV4sD3x6QC0h0q9=nmqxd0Hn6rkyE+_A@mail.gmail.com>
X-Gm-Features: Aa3M54qbItNtgIz-ohb-8SpmEba3f8pmig7tfK4RQ0NSEyFNTmW36zQUyWBh_TI
Message-ID: <CA+zrezQM5EKJnGGt_tBV4sD3x6QC0h0q9=nmqxd0Hn6rkyE+_A@mail.gmail.com>
Subject: [BUG] vfs_getxattr_alloc() slab out-of-bounds read/write when xattr
 grows from 0 bytes (plus SELinux/ksmbd siblings)
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Subject: [PATCH] xattr: do not re-query handler with size 0 in
vfs_getxattr_alloc()

Affected version: verified on mainline commit 21a7f44fd076 (7.4 merge
window) and 6.18; introduced in commit 1601fbad2b14 ("xattr: define
vfs_getxattr_alloc and vfs_xattr_cmp").

Triggering conditions: CONFIG_SECURITY=y with any filesystem whose xattr
handler treats size == 0 as a size query even when value != NULL (such
as FUSE with CONFIG_FUSE_FS=y, including unprivileged FUSE mounts under
CONFIG_USER_NS=y, or concurrent setxattr() on filesystems like btrfs).

Problem description:
vfs_getxattr_alloc() queries an extended attribute's length with
handler->get(..., NULL, 0), allocates error + 1 bytes if needed, and
then calls handler->get(..., value, error).

When the initial size query returns 0, krealloc() allocates a 1-byte
zeroed buffer (or an existing buffer is reused without reallocation),
and the second call invokes handler->get(..., value, 0) with size == 0.
Multiple xattr handlers follow getxattr(2) semantics and treat size == 0
as a size query regardless of whether value is non-NULL, including
fuse_getxattr(), btrfs_getxattr(), ceph, gfs2, hfsplus, ntfs3, afs, and
orangefs (note also xattr_getsecurity()'s own "!value || !size" check).

If the xattr length changes from 0 to N > 0 between the two calls
(deterministically from a FUSE daemon, or via a concurrent setxattr()),
the second handler->get() leaves value untouched and returns N (up to
XATTR_SIZE_MAX = 65536).  vfs_getxattr_alloc() then returns N while
*xattr_value still points to a 1-byte (or undersized) allocation.

Verifiable impact on callers:
- cap_inode_getsecurity() (security/commoncap.c): reads cap->magic_etc
  (4 bytes) out of bounds on the 1-byte buffer.  If N is 20 or 24 and
  the uninitialized/adjacent slab bytes match a v2 or v3 capability
  header (byte 0 is zeroed by memset(value, 0, 1), matching the
  little-endian low byte 0x00 of VFS_CAP_REVISION_2/3), it returns the
  1-byte buffer as a 20- or 24-byte buffer to xattr_getsecurity(), which
  copies 20 or 24 bytes to userspace via getxattr(2); for v3 (24 bytes),
  it also reads nscap->rootid at offset 20 and, when mappedroot is valid
  and non-zero, writes 4 bytes to offset 20 (slab out-of-bounds write).
- evm_calc_hmac_or_hash() (security/integrity/evm/evm_crypto.c): hashes
  up to N bytes out of bounds and sets xattr_size = size, allowing a
  subsequent loop iteration to skip krealloc() and write a later xattr
  past the end of the undersized buffer.
- evm_main.c, ima_appraise.c, ima_main.c, ima_template_lib.c, and
  aa_xattrs_match() (security/apparmor/domain.c): out-of-bounds reads up
  to N bytes (and an out-of-bounds write in ima_main.c when the inflated
  xattr_len is passed to the second ima_read_xattr() call).

Fix:
Skip the second handler->get() call when the initial size query returns
0, and verify that a nonzero fetch does not return more bytes than the
size passed to the handler (returning -EIO if a handler violates that
contract).  Widen size to size_t before adding 1 to avoid signed
overflow.

Reproducer and testing status:
No reproducer has been run yet; this report is based on static source
analysis.  The patch below has been compile-tested (fs/xattr.o builds
without warnings on commit 21a7f44fd076 with KASAN enabled) and checked
with scripts/checkpatch.pl (0 errors, 0 warnings), but has not yet been
runtime-tested.

AI assistance disclosure (per Documentation/process/generated-content.rst):
The issue in vfs_getxattr_alloc() / cap_inode_getsecurity() was
initially noticed during AI-assisted static/formal analysis of LSM hooks
on 6.18 and 7.4 using Anthropic Claude. Google Gemini (Gemini 4 Neon,
via Antigravity / T3 Code) was then used to audit fs/xattr.c and its callers on
mainline commit 21a7f44fd076, draft the fix below, compile-check fs/xattr.o, run
scripts/checkpatch.pl, and draft this message.  I have reviewed the
analysis and patch and take responsibility for the submission.

Fixes: 1601fbad2b14 ("xattr: define vfs_getxattr_alloc and vfs_xattr_cmp")
Signed-off-by: Russell Harmon <russ@har.mn>
---
 fs/xattr.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/fs/xattr.c b/fs/xattr.c
index d9f035610f0b..111111111111 100644
--- a/fs/xattr.c
+++ b/fs/xattr.c
@@ -402,7 +402,7 @@ vfs_getxattr_alloc(const struct mnt_idmap *idmap,
struct dentry *dentry,
  const struct xattr_handler *handler;
  struct inode *inode = dentry->d_inode;
  char *value = *xattr_value;
- int error;
+ int error, size;

  error = xattr_permission(idmap, inode, name, MAY_READ);
  if (error)
@@ -417,15 +417,21 @@ vfs_getxattr_alloc(const struct mnt_idmap
*idmap, struct dentry *dentry,
  if (error < 0)
  return error;

- if (!value || (error > xattr_size)) {
- value = krealloc(*xattr_value, error + 1, flags);
+ size = error;
+ if (!value || ((size_t)size > xattr_size)) {
+ value = krealloc(*xattr_value, (size_t)size + 1, flags);
  if (!value)
  return -ENOMEM;
- memset(value, 0, error + 1);
+ memset(value, 0, (size_t)size + 1);
  }

- error = handler->get(handler, dentry, inode, name, value, error);
  *xattr_value = value;
+ if (!size)
+ return 0;
+
+ error = handler->get(handler, dentry, inode, name, value, size);
+ if (error > size)
+ return -EIO;
  return error;
 }
