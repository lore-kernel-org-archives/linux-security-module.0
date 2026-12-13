Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123349;
	b=F89lcVBASBrw83T5dWELBJG8i0unryBZ4tNvoXdyk4l6QwmGoiee/7MO9OykRzdnuJDE
	 IgiQKu7UNOSzg7dgC4TGBwfoO4SQW4AE7syvflAEazjkHqlC3SC1zg6WDvh/Uft/G+te6
	 sLrkZeD3QOmzfS8bXjWg171N8DQqGgVkS9PBxBKBFWiGBj3QmytiCVyQEdXZZVadj4698
	 jb9qcPf//Chilu+OXJEBwwA4e22UjVVh3+3PvQYjoBCfnRiSgvLtEe6YMIyFhf+w5iGRA
	 8bE1wAaV6Gs0mULw45Rqt/vZKZ0SeWlzha1bLG5t0T1ZNtMgOUdcKJ6KEavD9RKEbRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NAyuBqtUMzNG98RzmrKo0cc5aNw1cU5EAZLzdCNHYV8=;
	b=B/QaX2ifivoAWPIXwcU4TZxpmgaWdZdHiohabZUanx5slnoGOCPcqOUSox50DPLSsF0t
	 /+UYNwWIVvpu+sCOVNGflKivqDkKVpXe4vy2u62EAS7lJA/qrnAoOvomugX1NbfnE8eEx
	 R/x4PD3Pkl0rybAl7UAFhsRhmoiLzb0jadSVwuh6jqWNUvR0kccJdtznKuXor2AdhtZ2R
	 2RYSsJ8fPr/Ci8wL6NTquSaUi8T6cvFiW/REJKQV2s2BcDi/2UILIhTMlrlko7NWd1KPa
	 h/48bwKER3mpq1cjE8zBDZQ9dVYW/RgMZ8e8bi+jHBOZ5aVAzZhFA9VBIWckWhpBZ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IykgPkn;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74476606A325
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 00:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74476606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IykgPkn
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f045b921caso12863075ad.3
        for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 16:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797123348; x=1797728148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NAyuBqtUMzNG98RzmrKo0cc5aNw1cU5EAZLzdCNHYV8=;
        b=0IykgPkn6A/pfX4y3o7KCJ05/0ZGiVIyU5AsdUDn57YqcZ6y5NJq/37/wNK5j2ENrB
         BQm6uUs0XY0pAW0pv9hs+gquGwzP87e/Ez79Nm2AQeNEmmzKvgpxrch88CdQkh94/v+Y
         DAg5FesaVezbKGlqsMyzVpREvuzGqIa52Uee8bOAGtlPdNiV+uDCea2mBgTGd5pOZatU
         1aL4Y2Jhr5c6w2UBK76XAzVPPN/nLCGCmQIbHasLgAt004vkRX4NBTAi7z0dMNJEJ95k
         wxt7qa7OpKW2dYpeAnjIdyJbNIGfhtBMWQF9DJqQiK3M7OZgiMq144hT26tjYlojvpeZ
         6bSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123348; x=1797728148;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NAyuBqtUMzNG98RzmrKo0cc5aNw1cU5EAZLzdCNHYV8=;
        b=ljjb5DagvIQSiIN0wkfn7RyZDZgWRGA4pGjawrR8G+g2st8oWUEypl8niS1ANLL2vb
         XAWMjso9o67j935dmemMcXoyBRQ69GpXK9/7ihqiIaJFANEsNbux4rCDFVgxFtmPcj4+
         mWxe/LSK7fyh7UDR5BuVA1BsFmX8icoiUK1GLDwNantwanOTUP4eKkqgonWHCUUgibPS
         0UkSi9CJfU6m6vmqO/pWjUt8kVcIbBcPPTZK6OGUlSE1hLIAEC1dHiko98MGk7Ufkl1v
         Irgkgm7X42yteDFtTGeZdchFS63lcpHNXCeHuOYCLyS0pwwVQ2lYHM3jtaHiuub9HkMf
         hYPA==
X-Forwarded-Encrypted: i=1; AL+hErE2Ttn/e0v6w3Qet97YUtI78u6V2wk0RPirBPJIhI4OMD5apJDjjz7iVZfzdjQ/+uoa8wFeiFi6obNQkwIgs6ZGD2GkT2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnzds+aS7d4fQ7eOPnk0B+1cvyiwhSc+wMqQR37Dxgt8LniQzi
	flVVZUMiRTKuAV1qcIlmnk5jEzg0py47Lk4q7LJy/Wefx4rMsi+XolWG
X-Gm-Gg: AZFdTZdL8I27HnUYa01Uud96FcQUVPhBf32zZr9UAepTOOposYNOay6GiGwGIi05L3p
	S4wa6rQjjRH+kt/Qi+KfHDzaUhT34hC6ySzcLQG3gclfTPy4eDH8wx2sFt/TdoLNRgZJd6HJlnU
	Ix24t82j9FGQ5g2tLVIROwcx4G2ccHl2T6Pk3P7oEa3uv6VxQQp3ofUHIDliDHIqmGGWNKvEi/M
	WT4ZenRMSs2Y/6OzIDDyVGSdUeT4djeaBBMxN5d0ZlDRTz8Gtguc7QdB0JZ/JrjO2oGNjKjG4cd
	A7A1axirWfrkmL1mb0aZVA+oaaYcaJhg1YXMa+h0Sx8cn9HwHnPSJ7H34V/J0g3J0mqS37AE9ng
	ZDXzKj9CrJ6LPqpi8YoolxN0S1vXB9tlDa3Erv4SltqHjNuq32tGHzbzS+YdS204DosHN1SFzso
	nE/JiGe0btLmIiGugNb6T30laqi2EYEHg3nhh1G0y2fmBmdoT76LJlBqFW+fa+0u8OBl5Z5oYoT
	eeOiXC5SC1qUJR1nkoqjst/odPmO4FbD2vgDvB6NWOhFPltgaV0Nx7W+GXsQ7SKTCJXQEdwfg/N
	3RjcRvqekV0dEF1Pzjix5tolM3iXZcX6T9WRp/sF2LvEXVw/FQ==
X-Received: by 2002:a17:90b:2809:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3b8e9fed126mr1479380a91.28.1797123347655;
        Sat, 12 Dec 2026 16:55:47 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm5672652a91.2.2026.12.12.16.55.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:55:47 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>
Cc: Chen Ridong <chenridong@huawei.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KEYS: don't stop at a shortcut when looking for nested keyrings
Date: Sun, 13 Dec 2026 08:55:34 +0800
Message-ID: <20261213005534.9426-1-dingf3ng@gmail.com>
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

search_nested_keyrings() goes through the slots of a keyring's root node to
find the keyrings linked there. If a slot holds a shortcut, it descends. When
it comes back up to the root, it assumes that it was below slot 0 and that
there is nothing left to look at, so it ignores the slots after the shortcut.
A nested keyring in one of them is missed, and so are the keys in it.

It takes about 17 links to keys whose index hashes are similar to get such a
shortcut. From then on KEYCTL_SEARCH does not find the key in the nested
keyring, and operations that need possession of it can fail with EACCES.

Keyrings are either in the root node itself or below its slot 0, and slot 0
is followed before this loop starts. Anything else that the root points to
holds no keyrings, so skip it.

The loop descends since commit 4a74da044ec9 ("security/keys: fix
slab-out-of-bounds in key_task_permission"), because it used to mistake a
shortcut for a key. Skipping the shortcut avoids that as well.

Found with the help of our verification tool and the AI coding assistant
Claude. Claude was also used to write the patch, the test and this text.

Fixes: 4a74da044ec9 ("security/keys: fix slab-out-of-bounds in key_task_permission")
Cc: stable@vger.kernel.org
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
linux-next no longer has this loop. Commit 75b037b3eb6d ("KEYS: Replace
assoc_array with rhashtable"), which is in the pull request for v7.5,
replaces it with a list walk that looks at every nested keyring. So this
patch is only for v7.4 and stable, and there is no upstream commit to
backport instead. If v7.4 is too late for it, I can send it to stable only.

Tested on v7.4-rc6 in QEMU. The test makes 200 keyrings, each with a nested
keyring, links 17 such keys to each and then searches for the key in the
nested one. In three runs the key was lost in 8, 3 and 13 of the 200
keyrings without the patch, and in none with it.

With randomly named keys I did not see the problem in 24000 searches, so I
don't expect many people to run into it. I can send the test to the
maintainers. I have not run the keyutils test suite.

 security/keys/keyring.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 357f563..7ed2016 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -785,9 +785,10 @@ ascend_to_node:
 		ptr = READ_ONCE(node->slots[slot]);
 
 		if (assoc_array_ptr_is_meta(ptr)) {
-			if (node->back_pointer ||
-			    assoc_array_ptr_is_shortcut(ptr))
+			if (node->back_pointer)
 				goto descend_to_node;
+			/* Only root slot 0 can lead to keyrings. */
+			continue;
 		}
 
 		if (!keyring_ptr_is_keyring(ptr))
-- 
2.56.1

