Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233649;
	b=ba/lglW0FMawFBqqDEr0FUa+4jZq8Dzl1UjNXsBeYixkKh03tX5e0S/j6/d4CW7gOixg
	 SH5RyeizkYB5WlQmvybRFJRUfDN6vdre65oMIBTGyrhUFc7TWgI8IFpv8vd7JYNXGkz6t
	 nhJ04tuSIpxBUnQ83yLK/fid8wpVFo3xef6dGTzxtwxeekZ1TtA81v3dPs2SCYZXoZXQG
	 fHZzE8Oe1WLQN+NGsQs2HAz89Jfc8fPuD+ckCpFenQpJCKwpijGXN2f1+8J/pYRAJ1Efn
	 lwq5zlHcBx6broyvwDaZGb1TFppFg76C8ijgGp0W69rKHObYt/Y9Huld8kYGc8ZqglA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jAXrmVHFWM5VrrOQJEYS+2t9iwwiq5l3dOqdT+gmCXQ=;
	b=wvBONSd6O+yhBmUyOgeskh3ecAi5mZnnkMc/f8t6L4Q5K7/G5h1fDbzP4KdbfaJVmKlw
	 KSrDeVglUMFg8PoJHszqcZKrrYulEZCMySLEr3NxMAV3hu4DI2Yahi7ZSXEVEHTk2ibrz
	 Dgyoitx3e0TPko6iqz7lMN2zhRBYklAUV4DPoNOLOx4CQo2lK9jeToyW1+x3AlS1PQo/7
	 4zySU5jvPaCrMYCNkNDAcM1yVVcjtEHJZ8dkrPjvN4f7Vdj9LSSqh+bvBNx1xAGTrQowV
	 If2LiJ6QMgo8k9/6ZR9rkSkeVJQZ/CXHQ2c/V55oq1IHyDNZzF2ZN/nPFDwkIl3rU4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADQckItH;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECD3606A322
	for <linux-security-module@vger.kernel.org>; Wed,  2 Dec 2026 17:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ECD3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADQckItH
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-14394530ec6so9242901c88.1
        for <linux-security-module@vger.kernel.org>; Wed, 02 Dec 2026 09:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233648; x=1796838448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jAXrmVHFWM5VrrOQJEYS+2t9iwwiq5l3dOqdT+gmCXQ=;
        b=ADQckItHTQQSz7IBBTHflOmX/XOzH+znAYHXE8qcYjB//uoo5JHbVKNw6Lns0NFvBu
         lbTexEX+Xt5mn/g+pwk5i5Iwt5GRD2l4eJIAh+yoJQ3TTLVi6YzR5sfUVkxBiH4QOqqj
         UTWUXIrYgbqtad/MrmevW5VYsWWVzQSooJ/FLqTbBbHgMCHEAhJR3lXQ58zuEz+4F9WW
         f9GdvAU1gGqLJNKH3xZZLx8R94bWltI/1ma4YeDDfYyBjEPxKSTpeZ41laZ8VrZLmM+3
         PaFBNse84QblM6gEHtrYQykjOcYQsYFG2IVfoUuKoZxixF1SIRPXTFjRs0+kDNfPpJrH
         aK9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233648; x=1796838448;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jAXrmVHFWM5VrrOQJEYS+2t9iwwiq5l3dOqdT+gmCXQ=;
        b=LEdHqPdU/rJbO/KcocMpb2/lj2qd34OcjdSTQuFjOQwl52SbQHWDcOkh85fXrsYFcH
         8nLzMuM5yuc8Q+SHCME3GgPuTGw73BikI0mUQ+iLIsVa9I+KzZQ+bNXiU2pKv1nVcE66
         EIxDwD+cSS5D6lH+GL8lVRj6rrgIqaSfOkkOhWBVnS9Dihx2GOmn+V0IfmL2R1mzHHD0
         AHwawXtxDSAlthV3+NbOKK4ZXc2WQ/T2sgcID8h4ErKfnD39ljqJK+ssD7v+8dsgCjZ0
         WSCmZ7Z5FGn+PncaLb4KOxgMrYhoPljcXUEs0zIPIsTFqjWgv7mSwGszdn1PXOZ6b+FR
         uXfw==
X-Forwarded-Encrypted: i=1; AL+hErEvvYPszwGAY4lGt7gXlhL4IZInmbAVxYY9mdfSGXyqFOm8u9DvsGah4w/KYMkA8MuZVHjMDOy4cx44mkBJpNaA+rMYv0U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8J1z9q7BQkdZ2WBljPIjCDAoDTgjvKgf+cvaM1tImp2pIUIMjh
	xTAR5x+Nvw5G1anVIvOkLNSw2MrRqiGM75U3cgdILPQjPMpFAKX9vNeN
X-Gm-Gg: AZFdTZctvZnioYqX33t6H6FH6hbaU2QUEIvn1vgBMDUFIuDHOCkMz2BieSP9AA/KLl0
	LxNboRfkBWcbmt3RHiazVYyrxBNxXbaQOxER1XZGCPbxSJMsOrLC4I4Cje0JyCnxFY0zpMMDu/y
	jT5015ImQf/BtqyA5NnxceQSr8kGXRO0fAGQxvb+xD5YdXIIoRXnFwffEdXEEKCqVSjfk/gtXRn
	guWAa0C4jwQFOCFy/E/ZcjK59hcIMI57vD6pNIX5oM/OQ8SVPQsT2+0RD55oiZei0zR91F08YJJ
	/O/42SF+x1To3L/Q/dE41N6bCGhbf0EuQ6JJymBP2AIr1Phb52+ULTSpIrLmET56AYgH6hlE+w/
	JHi/4uaae67ZJyuUid/WzFJxjRmA3aPsrfnRXjaHgGn67KU4ncHxLgI1ZIK3lywhH3KYGr8AjQ3
	cT7LZKzNIEflsdhTNwTGQdy1c6UcU07HvzYmHUd/y2CYa++Fp1fVpmoWHCFZzuzoM8xV+5hT+Sz
	TIaUn0ebDVQ/aDCYzfofKAx5CcaGXz5cQDZFRRW7T42A3dVJdel1wItg41qbNHOs7GHsU3U7I21
	WMbVqX/z5rWjGLkj48sxmIquP2pmDooE9Ey/HEPnzKt3RiUhKZSAYxlo6KUy0XKOzgPB
X-Received: by 2002:a05:7022:45a7:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5568c7032mr57422356c88.20.1796233647584;
        Wed, 02 Dec 2026 09:47:27 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm149126164c88.14.2026.12.02.09.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:47:27 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: Guicai Ma <maguicai@kylinos.cn>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] apparmor: return 0 from unpack_tag_headers() on success
Date: Thu,  3 Dec 2026 00:47:21 +0700
Message-Id: <20261202174721.3676225-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

unpack_tag_headers() returns int, where 0 means success and a negative
errno means failure, like unpack_strs_table() and unpack_tagsets() which
unpack_tags() calls next to it. On success it returns true, which is 1.

unpack_tags() tests the result with "if (error)", so a successfully
unpacked "hdrs" array is treated as a failure: unpack_tags() destroys the
tags, rewinds e->pos and returns 1. Its caller, unpack_pdb(), only checks
for "< 0", so it carries on with the tags section unconsumed and the
profile then fails to unpack with -EPROTO.

Return 0 on success.

Cc: stable@vger.kernel.org
Fixes: 3d28e2397af7 ("apparmor: add support loading per permission tagging")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
---
Changes in v2:
- Add Cc: stable and Guicai Ma Reviewed-by and Tested-by tags.
- Say that the profile fails to unpack with -EPROTO instead of continuing without tags (Guicai Ma).

 security/apparmor/policy_unpack.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/security/apparmor/policy_unpack.c b/security/apparmor/policy_unpack.c
index 24fbce2e4322..b6864757e6dd 100644
--- a/security/apparmor/policy_unpack.c
+++ b/security/apparmor/policy_unpack.c
@@ -841,7 +841,7 @@ static int unpack_tag_headers(struct aa_ext *e, struct aa_tags_struct *tags)
 	tags->hdrs.size = size;
 	tags->hdrs.table = hdrs;
 	AA_DEBUG(DEBUG_UNPACK, "headers %ld size %d", (long) hdrs, size);
-	return true;
+	return 0;
 
 fail:
 	kfree_sensitive(hdrs);
-- 
2.25.1

