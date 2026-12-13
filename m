Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189423;
	b=SDS7paByN1rIEh0d/3YFWYg0G2rHKP4u7KOaoEaiiIb/wAH19VUwAt5D17/emOuLr4CJ
	 R+pvl7dKNzzyrKhgG7/byQ99BL8fxRwyXg1UQg2CX731dt2weKRjQB6Pu6RzY9L0o/Uky
	 y/+k6Kbf2YjeL2YoPjqOc2X/h4b7BNqJGF7/OhmGLcxNZIdyb/wKliZWcLNDS6TuP9A4v
	 0gHNG7OrzXuLRkvLobHTLZEBvm87IC2/g3pI5RHkKVDmwDsuMDFhSiJY33jA7pKpKMCrD
	 IriMYLhtpQRdR8ghT7rHcqvWa8vC3OnGPxQuEvEIKM/5kYM4/5vUyxKpuMQxrT3lvHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189423;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vyQOv84nVcaAqJ9eiwE15w+7TtyKq7oFJFTB9zFGZgg=;
	b=WH32rSc7U48edWNpIXtRtJ1nlQTZpIVg6zyHSl54yaXCyD4JRCuFNUe1OcLZ1wb9itxQ
	 uEceKzsgbdhPvNQv/nj8sckEO9j93CvxKA7Q34jH0sSnuzXQfMtHrXwOatZi1CdizRyyu
	 dLBnZyzxRStZnS90sdqyqqLCZX9dSzFAtPhTVwUauDXig37rsTbibYTJmGWB6GKsQhnGu
	 4Mad9ScgkZFNA0b8y99Ke7yo6wayA2JCMCxL2LHbkKgxui1Ao5lb1Q6KlAOkNnDSQ6YS4
	 jvLFWD4v4g2UgHQWQLPytUopn/sEFhV1zrTAO4168lraRzay1mfXPgih9sO06IBx1bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=Lw+qyiol;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=A1vnLe71;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBFA606A31D
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 19:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=Lw+qyiol;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=A1vnLe71
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 15F14EC01B4
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 14:17:02 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Sun, 13 Dec 2026 14:17:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1797189422; x=1797275822; bh=vyQOv84nVcaAqJ9eiwE15
	w+7TtyKq7oFJFTB9zFGZgg=; b=Lw+qyiolhM9Licfhit6ths2Gnq5KycYLmcHYC
	mYn93bAakPjUIkHV+uOUfQukPGdJnn9iE0S+FfPLzgqBWp0CkytP3l2iNz+U5+vk
	yYKCSJzsj748lQGySzmEcfPHz8pMKgXdCd/WDZBB/PkD+qhbiDePixs6eq20752J
	KznfM7eeEfoBS5autFk/cL9qnN2ZVYRmjN2UfnzRgLtdH7fogOZ2+aLXeN7nfwS/
	xIqq06XrYPVxZ1EO8NH+tA9X80cDCsbvs3EReKSfmmjaTADwETTYjacU2gTgTVFD
	z1DsVlQFw65zZ+MqEDpjclspPSjaJUmldhwcKi9gzt+CTDtBQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797189422; x=1797275822; bh=vyQOv84nVcaAqJ9eiwE15w+7TtyKq7oFJFT
	B9zFGZgg=; b=A1vnLe71C/rgeudZeuctAt4kp5gHPIm8guUT3U/9ZjfpNBDmjDY
	uOQdPKbHkfSkuFA7UMPJtsL8KGOa4aqA7LFGuzMdgTk+Az/kfGoFDsslQhTfRzzB
	v5eS0hi8CaNxKfz7Ft4y7WOxf/vs8dMgb7+Y/A+x3BoGEN7l07oDIasDlA8U6eB2
	0CZzjwQTFQZAN0kBlizJ7y+1sdBJXnA/XijxJi13t80PEvp3Uv52OM/T3UaxX0jp
	0Llvh0brcQF2Y5RSKB410N+TPVSSte5j0H3d8VUSTYbdJb7LAZVvPnXcLtPLV+AH
	yTY4fnUZI9gLC1Iw92UbNruJ8yDEduKmU6g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797189422; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LXNlY3VyaXR5LW1vZHVsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jltBh2Gkx89GvNCWNNxtkv3Cj6lwVjfwJtV5yrd7AQ7yV5J
	e4A4WegKsYWCoqqu9QL0yJjn0S/h5MK5npZ8nQv8JJ+RbrCbHqCIJR7ISIxqX04j
	R5kP2DHXJJ6pEOeHGxO2/xvRez+oto+f9bnye5htc6vmDvVRF4C+M9MqYbBG0oRy
	jdta9G0lvvD+e8bY0T2nZmNh09UX7xWOJYB5Xq09oPHQlSfENASGpCXEDIZCrD3a
	CywZgBEcF+jaQONsSWU0joRDF2CbuVe0Zu4dzd1NST7G5LQJSzQ104FRQBZn6BYl
	188og5eaC4y5y4DYxJBOjplXfHrUc9CHK2Mu3eQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:OEAscyri68C2wPb86wtby0p5sjp/sp43iHRBsXCJx3Q=:KDHZNhGRAs5+x0ZbjOBXzbKGxSlBwCyXfOJmxkhiMDI=;
X-ME-Sender: <xms:Le8ea4DEU29_-GBIX8GqubN8e0C8Vn9vZA8gW3Bya302-qLSJJ3UUQ>
    <xme:Le8eaxhrZDLVWjWZvHtkZgA5LAOlgCNSpcHLzg_kzsKLSQyh7GSSmeIp5GjrzTCSK
    QU3lkVncW5NJlvQKr-7semtqB2mC3GWvFe9F0GaFUTjPh6CRCLJhTQv>
X-ME-Received: <xmr:Le8eawk3A6XKHZ_Gl8VCEOMNOvtpv3PcwX0tXaYmgd75nOxL_EX0nZDesEY10JOULhsDclOuNTUXhEIvoBKuu_rFcLJGTfptLVg_ECEttejLcwWD6UqDLHg>
X-ME-Proxy-Cause: dmFkZTGtoc3iIoMu6yiu3RwRlSWesWXpu/7Cfbxa48k9+Gxa9OYdZ2Md0lsLVwbIn9I9A0
    2376CQ36wnhJ2bb+Qtbqit3BuVBnjBdWIsmsPF5Fegi7QkTzAzN6tBU+P6gbSX7pKJALPV
    wnG3/SHlPw75WWBwQkt4/SLzejj8JUz50oxBvvpHeU/tJooKeipMtNBEyKbwRWb+S8oGqg
    6yMxpozgDLBUZdz6vY/qw+77qAdd2QkkL8BkTwHI1vGrW8ieoYH4BINAAuRxakKbHpXRU/
    iXaQTQd7z4vMzgLlMvheTMPgG3PaKGRUMGqc9Ot4ALNZ73wD8br+U+i/cBn3/zsnY27qQq
    zkgpCh71UV/jw8+xrVR+n7gSJEcpOxvEl0kXDerIVNzZLSGeTP37+kBmM5o1/4cOzedPJn
    dxyAGK2sTbIwuxrI239zcS51qDgAvn8ezU5Pfchp78gnwDGh0LKN10lJgNw45yLitprenN
    rIDqUMrOG1DlkS/yT3wR19Kh6GdUIzoDXv3Ffg6J6PwZJXTyd/2HqnkrSZdJaSV3xj1UwR
    QNBm2JmFhazUumKAAHlvjA5Esriw06a0x7poY3g69jjsjGfce64CU0u+I/t1JX3LZAt0OA
    WBR20EdQL2PLwO0KMlGiA8qNa0Yr2o1B0JYuAtMb1Jcso9ZUlmck9sKKpdFA
X-ME-Proxy: <xmx:Le8ea9qSPInITqHm16pCSYOIg-aaur-Rmh9g_uaiBjQFyhmOcU2eOg>
    <xmx:Le8ea5GY8_SJWZ1azsUEJeWih2j5DEX-iugLSBIgNaMZEEb94goHmA>
    <xmx:Le8ea5yJDNnhM6fqlxSSlx2hMC9QUod71xobQ1vaZAT1MKvyK0KbFQ>
    <xmx:Le8ea-rSs1m4f7-4ylQoOqVgw5Z7yWp0R5kQvjeU5t2CemaCed4f0Q>
    <xmx:Lu8eaz0iaPklUmvl5xZEOok39EHAXbHNHIkYlAXJepq7MaW6c3xVy0s2>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 14:17:00 -0500 (EST)
From: Tingmao Wang <m@maowtm.org>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Cc: Tingmao Wang <m@maowtm.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack3000@gmail.com>,
	linux-security-module@vger.kernel.org
Subject: [PATCH] landlock: Document missing errno cases
Date: Sun, 13 Dec 2026 19:16:48 +0000
Message-ID: <20261213191649.199292-1-m@maowtm.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

- If kzalloc() or prepare_creds() fails, we will return ENOMEM.
- E[MN]FILE is returned when FD limit runs out, which can happen when
  trying to create a new landlock ruleset FD.
- E2BIG can be returned due to reaching number of rules per ruleset limit
  within Landlock.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---

EMFILE:
    # strace -e landlock_create_ruleset -f bash -c 'ulimit -n 3 && LL_FS_RO= LL_FS_RW= /sandboxer true'
    ...
    landlock_create_ruleset({...}, 56, 0) = -1 EMFILE (Too many open files)
ENFILE:
    test@7-4-0-rc5-... / $ sudo sysctl -w fs.file-max=115 && LL_FS_RO= LL_FS_RW= strace -e landlock_create_ruleset /sandboxer true
    fs.file-max = 115
    ...
    landlock_create_ruleset({...}, 56, 0) = -1 ENFILE (Too many open files in system)

 security/landlock/syscalls.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/security/landlock/syscalls.c b/security/landlock/syscalls.c
index 29e9d5d7399d..f3314284efa9 100644
--- a/security/landlock/syscalls.c
+++ b/security/landlock/syscalls.c
@@ -222,7 +222,10 @@ const int landlock_abi_version = 12;
  *   scoped;
  * - %E2BIG: @attr or @size inconsistencies;
  * - %EFAULT: @attr or @size inconsistencies;
- * - %ENOMSG: all handled access, scope, and permission fields are empty.
+ * - %ENOMSG: all handled access, scope, and permission fields are empty;
+ * - %ENOMEM: Out of memory;
+ * - %EMFILE: Too many open file descriptors for this process;
+ * - %ENFILE: Too many open file descriptors for the system.
  *
  * .. kernel-doc:: include/uapi/linux/landlock.h
  *     :identifiers: landlock_create_ruleset_flags
@@ -654,7 +657,10 @@ static int add_rule_capability(struct landlock_ruleset *const ruleset,
  * - %EBADFD: @ruleset_fd is not a ruleset file descriptor, or a member of
  *   @rule_attr is not the expected file descriptor type;
  * - %EPERM: @ruleset_fd has no write access to the underlying ruleset;
- * - %EFAULT: @rule_attr was not a valid address.
+ * - %EFAULT: @rule_attr was not a valid address;
+ * - %E2BIG: The number of rules in this ruleset has reached the maximum
+ *   limit (2^32 - 1);
+ * - %ENOMEM: Out of memory.
  *
  * .. kernel-doc:: include/uapi/linux/landlock.h
  *     :identifiers: landlock_add_rule_flags
@@ -725,7 +731,8 @@ SYSCALL_DEFINE4(landlock_add_rule, const int, ruleset_fd,
  *   is not running with no_new_privs and doesn't have %CAP_SYS_ADMIN in its
  *   namespace.
  * - %E2BIG: The maximum number of stacked rulesets is reached for the current
- *   thread.
+ *   thread;
+ * - %ENOMEM: Out of memory.
  *
  * .. kernel-doc:: include/uapi/linux/landlock.h
  *     :identifiers: landlock_restrict_self_flags

base-commit: 9a4cba6130875374ce702a6f14f8e1c59a54df8e
-- 
2.56.1
