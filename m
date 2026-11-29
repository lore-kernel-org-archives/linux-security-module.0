Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795965838;
	b=evYnmgfxEuuvIalzQDcwUltQwoDyMACufGXanAdcIvdd9xcLXBZXKoym1mpusG4NLtOI
	 HoJfCc0WU2AfRLlQLY1RrBZ88CcqnoRXzB1N6JhVtR1JQCbGIe3BGOkZkF3FO8ghUSm1B
	 bMuqRp1yB8772i25UhyrvI/upJgiNPt7NweOhUCiemqBmmuP3dJvk+APQkfS6e31nybc7
	 a4tkDrOvEBgopUHnJt5/EsbG09gZFQpjdL7CJIO1zUNLxfb2KM1V/bXTaK6x5W1l+sFp3
	 K+/wl3pGk4Z3YkVlW0KqP32UkkKgg3wau27NPs51tGXhAqKVItG6q08LuCTRBXbKWrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965838;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aJywk/TWsjJkZDy/n5PAJvMqJ6KX4ckSqguwFlSzoCY=;
	b=kBWLnd6DMhtSvHyKO3u++4FanFNFEyfPI/Gf7PWInsBTilHj3bn++MfF912v1/dAtXWq
	 uG5GqC0B3Zz3qeoYWnspJggmNTH1S+idaA637E2D/sbyEeloj2RyXu/l2uj6hcNvfw9pJ
	 pNPaMZveHi283YF8fZkd+zCIiwrz/aj4X9d0R6AwK/rYC7PeU8/fnw2ChfDrFZd+oL47s
	 oFXrLBZfSNBKjLeUi054eAfFu+eR1xj64y9855KjkJv/TmkJqL6ZrdjD6pKCDG5fxKF17
	 EMdOkcGE2TknsNtMR2soDtN6OoOtSjnVj92Q4Yv/5KerWJwIl6AqYB/Ky/fRBXyvJ6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKcFIVxE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BD1606A337
	for <linux-security-module@vger.kernel.org>; Sun, 29 Nov 2026 15:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKcFIVxE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795965838;
	b=DuHvCsXX3Suv6Lzf8X17E3zCUuDks5oxwjQMopqyAIrggJHdBO1uRTuxZpbLAoe1TaUI
	 HcX6Icezv3FFpCYWvx2yZWwPFQSsOEy1iX8kKf1ejB2LRj1icazUXLXvP7q5I5cUnBHGL
	 w5Q1ikbbCQAvkcefwiPbvMxjSmhHNXk60kuSXVazHKHDYNsyRQ3hAw1OWZ8N0Rn8fvYzi
	 W28uZhijoTW7RvIQSNS0qRuSedmRgfuyKGsBIfkdv+5iTKB6j4NVDfiYs/ThJixjfKvIB
	 w7BhAqSfd+nwm7AgTfS7FkMerXTiRaGkIM6QMcOiVPBMIGg6IuJ0kgB/VjXBuKWCqsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795965838;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aJywk/TWsjJkZDy/n5PAJvMqJ6KX4ckSqguwFlSzoCY=;
	b=plmhHqgRJ+p/V2b/6P8qxlq5iQfe93cJgGokDGptWST8HxRX64B5ypZQHZ09fhpw1LZh
	 jvbisK/G3RCGNNjlM+G/oMIZHqVKgc6wwSXcB3NjmnLMprHSnnGQ7rJ50B6nDLvuZogLi
	 q2w9KZMOQig5uZXKepYt/HFVPmctRu8YGPs65nFn457XZZG8taWBOqb2JmJ1QNOIJx+o7
	 REgOliasJCj/fgJW9+Gc46LswmCb0UvZYnkfiVVT7PWcqd6u5n/GABQz2z+6Ia+B4sxhz
	 DaITLYQAzDI2JX6S5Q4heYgHov6sGNnsYT5awNEF/Le1CfHTGpbfWbZ51YdyLIcCfJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 928481F000C1;
	Sun, 29 Nov 2026 15:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795965838;
	bh=aJywk/TWsjJkZDy/n5PAJvMqJ6KX4ckSqguwFlSzoCY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gKcFIVxEcas3oaMU8OxPj6KbRycgRDjSiLHMf1pzg7LTd4ck7Uvl5dmQyU08j4VAO
	 /ops+ZU/sROY/V8FJFl8QHK/AxJJbncWHZr0RrZBxwXmrUMWooxt1rLull5DprMU6K
	 kjYH7m61V7sXjO1iZekBNhaC6X1qUNKrOJySfatCktxFmZ1Loy71FnnM91IzM0Vgof
	 /uC7GK//obIfftoz1Md18ex2X6ViYplfBYij2vG3n1YrEICpIW6BPRBLtbqN/jPvCo
	 b8IXiyyPiehHeuq/7fpsQNj1U46YOGkkaRzYJn5deLy6hj9tKJQpoMiqcRBVXDTVda
	 0RV1G1KugD2sQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E540E4E4F7;
	Sun, 29 Nov 2026 15:23:53 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Sun, 29 Nov 2026 10:23:52 -0500
Subject: [PATCH -next] tomoyo: check file getattr permission in
 file_getattr()
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-tomoyo-file-getattr-v1-1-b922309ea61f@northecho.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/03NQU7DMBCF4atYs64rTxgnTYQQ90Bd2M6kGQnbx
 XYhqOrdES0Ltv+T3neFykW4wqSuUPhTquQEk8KdgrC6dGItM0wKOtP1iN2oW475O+tF3lmfuLn
 Wih6D9dxbj24wsFNwLrzIdn99A514a3B85MIfF6nS/rb/RUeu1d3BST0/PBzQGkvdHrEfyaJGH
 ZxsksLKCV/Xi/ti2YccX35Z7yrrkGOUNqmBRkczPw2GzEg9heVgDXKwviOL80I2HIg9wfF2+wE
 7RNHyBgEAAA==
X-Change-ID: 20261129-tomoyo-file-getattr-9c5be65b1a70
To: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 Kentaro Takeda <takedakn@nttdata.co.jp>
Cc: Cai Xinchen <caixinchen1@huawei.com>, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
 "Serge E. Hallyn" <serge@hallyn.com>, 
 Christian Brauner <brauner@kernel.org>, 
 Andrey Albershteyn <aalbersh@redhat.com>, shaos <shawnq1@163.com>, 
 linux-security-module@vger.kernel.org, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795965833; l=4161;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=4ljDJg1NqJBhsh0lwJm0FwG0BMuSZrd3TGX8suWw68M=;
 b=w4LUq2Oiib/gBxxlBw9Hr7i6TgHxKhYvjnPmqYS3yEUEi1wWKd9wgtpCzy0U1Y9aFhaEe0pB1
 4WUKJzvZWT2BBQbaFY97a5cRNbjYG3XJq9FAPcAPsv4DkhoScfkucKr
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit

From: Christopher Lusk <clusk@northecho.dev>

file_getattr(2) reaches the path_file_getattr hook but not path_getattr.
TOMOYO does not implement path_file_getattr, so "file getattr" is not
checked: in a domain that enforces file::getattr, stat() on a path
without a "file getattr" entry fails with EPERM, but file_getattr() on
the same path succeeds and returns the file's attribute flags and
project ID.

Check "file getattr" in the path_file_getattr hook, as
tomoyo_path_getattr() does for stat(). The FS_IOC_GETFLAGS and
FS_IOC_FSGETXATTR ioctls reach the same hook, so they now need
"file getattr" in addition to "file ioctl", as fstat() does.

Found with LLM-assisted testing of LSM hook coverage.

Fixes: be7efb2d20d6 ("fs: introduce file_getattr and file_setattr syscalls")
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
This is on top of Cai Xinchen's "landlock: Add READ_METADATA and
WRITE_METADATA access rights" v4 [1], which passes a struct path to the
fileattr hooks. In mainline the hook gets only a dentry, which TOMOYO
cannot turn into the pathname its policy matches, so the fix needs a
path. Cai, please fold this into your series if that is easier; I can
rebase it on v5.

Tested in QEMU on next-20261116 plus Cai's v4, with and without this
patch. In a domain whose profile enforces only file::getattr, with
"file getattr" allowed on one file, uid 1000 on another file gets:

                               without   with
  stat()                       EPERM     EPERM
  file_getattr()               ok        EPERM
  file_getattr(AT_EMPTY_PATH)  ok        EPERM
  ioctl(FS_IOC_FSGETXATTR)     ok        EPERM
  file_setattr()               ok        ok

Each denial is logged as "file getattr <path>". The allowed file works
on both kernels. Same results in three fresh VMs per kernel.

Two questions for Tetsuo:

- With this patch FS_IOC_GETFLAGS and FS_IOC_FSGETXATTR need
  "file getattr" as well as "file ioctl". The same applies on the real
  path under stacked filesystems: overlayfs, whose copy-up already
  checks those ioctls there, and ecryptfs, on the lower path. Is that
  what you want?
- TOMOYO does not check file_setattr(2), while FS_IOC_FSSETXATTR is
  checked as "file ioctl". No TOMOYO permission seems to fit attribute
  changes, so I left it alone. Should it map to one?

The gap was found with LLM-assisted testing. The patch and the test were
written with an AI coding assistant (Claude); I reviewed the change and
checked the results.

[1] https://lore.kernel.org/r/20261117150542.1169451-1-caixinchen1@huawei.com
---
 security/tomoyo/tomoyo.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/security/tomoyo/tomoyo.c b/security/tomoyo/tomoyo.c
index cf0090df7eab..5d0fe089919e 100644
--- a/security/tomoyo/tomoyo.c
+++ b/security/tomoyo/tomoyo.c
@@ -125,6 +125,21 @@ static int tomoyo_path_getattr(const struct path *path,
 	return tomoyo_path_perm(TOMOYO_TYPE_GETATTR, path, NULL);
 }
 
+/**
+ * tomoyo_path_file_getattr - Target for security_path_file_getattr().
+ *
+ * @path: Pointer to "struct path".
+ * @fa:   Pointer to "struct file_kattr".
+ * @file: Pointer to "struct file", or NULL.
+ *
+ * Returns 0 on success, negative value otherwise.
+ */
+static int tomoyo_path_file_getattr(const struct path *path,
+				    struct file_kattr *fa, struct file *file)
+{
+	return tomoyo_path_perm(TOMOYO_TYPE_GETATTR, path, NULL);
+}
+
 /**
  * tomoyo_path_truncate - Target for security_path_truncate().
  *
@@ -573,6 +588,7 @@ static struct security_hook_list tomoyo_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(path_link, tomoyo_path_link),
 	LSM_HOOK_INIT(path_rename, tomoyo_path_rename),
 	LSM_HOOK_INIT(path_getattr, tomoyo_path_getattr),
+	LSM_HOOK_INIT(path_file_getattr, tomoyo_path_file_getattr),
 	LSM_HOOK_INIT(file_ioctl, tomoyo_file_ioctl),
 	LSM_HOOK_INIT(file_ioctl_compat, tomoyo_file_ioctl),
 	LSM_HOOK_INIT(path_chmod, tomoyo_path_chmod),

---
base-commit: 749a4de370409464cf8501ec5b2451df45c84eb4
change-id: 20261129-tomoyo-file-getattr-9c5be65b1a70

Best regards,
-- 
Christopher Lusk <clusk@northecho.dev>


