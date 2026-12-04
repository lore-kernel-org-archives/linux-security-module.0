Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350100;
	b=AD3l7TmqjCmbpXLm0v8wXtMxW75zJMDmac+kjvEngYnRMcxUH4DhwF7c3JRAUPXnl35i
	 Yk9u6NgFw3URG0/JEXyairgUn5iho40xU9XAiGIOwCsertgkDL6WRkYM2Uxz8hNX0h8jl
	 haVD3RtIpHaruSo4V0/MzHrZ5lq7bFsZ4ILzVMCv3A9bsBUTn4uPGKrNpsZvOGDstGJUB
	 iZBv7ctLYvFzhH+Du9LMOmkk3ng80u4C/0pig08qHHn2CT/om5yUFnCG1LiAxBLT+JEsl
	 AYSji0Px+Uzw+ugOHkfa5gGrecSVSsfrVudtRA0rlNrmpIV1Z6blIxc73FpT+RrYGzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350100;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7qT5ZWDpecV4gMzoPyGa4kZ2T5WE6myoMJT3A2FlYDM=;
	b=ja9kIAERhvxpkIhqg5gtYinFBHvnHDq9kK9rWHIsBDaii2yeql+sjV2SkuuWVXHoaesf
	 Qc0w5EY/S+yxEYCCmme0PkSsm0CbwAazx1nqQlsl1UnHD/nzKcp5SSoliPHlnxAHAkBD8
	 JRd1vaGVx/kwGbStz4Y4sCQu0IBQ1KFuaLZ5PdmYyWGPzKelXGpP+8DqyVFF+UpvsnFoU
	 SQzWwBuK5wEKLaIkl3s4EbhUnPSQSLcIdzPDn9PlcO5NWIIFoVB2lMH+zh6hCapoqaMXl
	 5djGMushr77ZXx7toB7B/N643CWUd+XF6VW6IDcr/t3zDkwyCJrteY2nasAlH26NxAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=i82yNvh4;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCD5606A32C
	for <linux-security-module@vger.kernel.org>; Fri,  4 Dec 2026 02:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FCD5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=i82yNvh4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=7q
	T5ZWDpecV4gMzoPyGa4kZ2T5WE6myoMJT3A2FlYDM=; b=i82yNvh490H1p4DoeW
	gycP+JwWwG7ho4VCp3nlTU7CknKztzMARbUd66Ik2lW85WL8H4GRqV1vPuX1R/25
	49hDoSQShZatqv/lJQdf+BIXgkoHNqVZ9PrdfvmGLjF+YMAJ8OpF9aR0uJ3cJw+4
	3DuMo60CZl9MtDPBvhriZkSyU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3_xVRIBJr+v_pMA--.42510S2;
	Fri, 04 Dec 2026 10:07:14 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>
Cc: apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Lukas Bulwahn <lbulwahn@redhat.com>
Subject: [RFC PATCH] apparmor: honor the configured debug message default
Date: Fri,  4 Dec 2026 10:07:10 +0800
Message-ID: <179635003085.74470.10701182849877618986@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3_xVRIBJr+v_pMA--.42510S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur15tF1DCFW3XrWDtFWDurg_yoW8tw47p3
	97WF98Arn7Xa4xJw4kAan7JFySg398Gry7Xas3uF17ZFZ8Jr1vqFnrKrW5CFyUZr95uF4q
	v3W7Zrn8ZFsrAr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi-J5OUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RJ7RGsSIFJK3AAA3d

SECURITY_APPARMOR_DEBUG_MESSAGES promises to set the default of
apparmor.debug. The debug mask is instead zero-initialized regardless of
that option until a parameter is written.

The conversion from a boolean to a mask dropped the initializer that
used to follow this option.

Initialize the mask to the value the existing parameter parser uses for
Y when the option is enabled, and to DEBUG_NONE otherwise. Explicit
parameter values still override this initial value.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 71e6cff3e0dd ("apparmor: Improve debug print infrastructure")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Would you prefer to restore the documented boot-time default or remove
the ineffective option? Earlier proposals take the latter approach. This
version keeps the option; users who enable it get debug messages without
having to write the parameter after boot.
https://lore.kernel.org/r/20250514071400.465055-1-lukas.bulwahn@redhat.com
https://lore.kernel.org/r/20260905123450.5620-4-breno3011alves@gmail.com

The patch was prepared with Gemini and revised with Codex assistance
(Assisted-by: gpt 5).

Built lsm.o on x86-64 with GCC 11.4 and W=1. With
SECURITY_APPARMOR_DEBUG_MESSAGES=y, nm placed aa_g_debug in
zero-initialized storage before the fix and initialized data afterwards.
With the option off it stayed in zero-initialized storage. No boot or
runtime logging test was performed.

 security/apparmor/lsm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index eaebc3c60c5af8e7a86434cebbfe6ed9da968dc1..396f3947f35ee4fa9a08bacedc7df0e982c02250 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -1966,7 +1966,8 @@ module_param_named(rawdata_compression_level, aa_g_rawdata_compression_level,
 		   aacompressionlevel, 0400);
 
 /* Debug mode */
-int aa_g_debug;
+int aa_g_debug = IS_ENABLED(CONFIG_SECURITY_APPARMOR_DEBUG_MESSAGES) ?
+		 DEBUG_ALL : DEBUG_NONE;
 module_param_call(debug, param_set_debug, param_get_debug,
 		  &aa_g_debug, 0600);
 

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

