Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636751;
	b=uAYHoGH1rhIP556mbby6Esb/Na8yVEJ01gbhe+xUFBHhUGSMiNhIVRMbIWHXifUcrm6x
	 PdpTTpeQVDHpV16sJ/qdaqb20StPR+dtpKUvPC9uHb7+eJ3ohEy0d8MWofWkNuk9Ug0Y5
	 Wmc3Enhy3WYkXxVkPq3FAf8VWst87lnAx3WbgaSbHwcVvaEdWJZ75vRqGkTCz+2nGSzfh
	 apcckr7T52LROgsrWxlev6a1XdoWRqnlT6s7QBBymVg9Ut35+kf+lZJ7VfzY3IWSZ2dwM
	 ZG7KlQn5UFYrhvult33+5SXDeNTJVT/0LdMqFGQuwsHHi53RE3lyqXOZqChNLT4q9aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XqKzwAWTphmOiA+6xx0IR2qfHsMf1vzOPb/orGVhc1s=;
	b=1YbxqO/2hFeriIfQ6m6KZMfNi7Rf5dcImEmvfwGkCEDGk0QMyCIprMBhdRFgLBAyqIXa
	 3KX2SEv+ryPvB3AkNlK0EgUdAaqZrCDYx6UA5sh7H8xjuC8gfvMERGpAiB994UXmuEB/X
	 l4xFIgJfHsJkmZ8pcuUm3fohUnOp+aEYBN2bmikgCVZ17425gYwQ6VvdKnwYHaPoZxuwL
	 +SqlMvM3SOaQWjRaf4KIT4SP8L9zLmuHfgN+lF1sxUnQkx/jdogquU5XXsrIbXM8X9UMO
	 FCKRNiul8p0r9rTAzD7Gcyv3mKuC1vNbQSjI1rRxEfG84QXgz+5TCkDBJ551p9GIvoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDOg+LBx;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE303606A31F
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 13:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE303606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDOg+LBx
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f712c0186cso42043675ad.3
        for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 05:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636750; x=1799241550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqKzwAWTphmOiA+6xx0IR2qfHsMf1vzOPb/orGVhc1s=;
        b=qDOg+LBxL6y7jQ/9gyYvrcfFtNtagymit6LZYKu1Dd4lsjz8xSXolLxajGGUp/nE6q
         uLm+GtdeHkJVWqHpSuUp/Qj0VrepUL2m9279Db+JVw2CtRTCSsx2vJ5xsLFMdOOhGUfU
         X2GdzUDU8cY3S1T/VrimTGprBccZUHgKNDYjUz9DuiMl5IoMM/+ptzUnyhqqisHCuf6k
         /pS7xFyHDZn1VGm0RV7PwP/SkyctBZjfnUiLS3llxKAQtjSUeSkO5g9o2fUsFL1BTLBI
         DrR4g6ww1iSnR9fuQHoG7utmXdQ4lNKCEBXHppiAR+GbNkqC7R/H2Q8oSu4N3eFIKD8m
         0Z8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636750; x=1799241550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqKzwAWTphmOiA+6xx0IR2qfHsMf1vzOPb/orGVhc1s=;
        b=NVPlbhmxAHjajLdE0mIBbqeg21KLdiVNK+XX05W8UtSSeriR6+OYiCZ8adxgEmt7bU
         OtT1AlTfsJFXi4jFX64pA5duxECG64Yr/LFrdgz+jF7DSkcT5VBwHUjGy3Dcs1TiS12E
         DiZS19/EVwiDrDSG9VOdIwzOaGCYtkNCD07qroV87MK5ObnVnnVPQAUNBzUjQ8A0qUmG
         NOGTueejoui+Hh5vRRpL6jteFZXTSWcMp3XAxD6+1Rgi8eos7e4v1OyoirvrHgt7MjL2
         1I5sC1QGjkzCJQwOLVJyiNTlMhqV0LBlOCUXKRCisE/6BHo+RkqC1m0QqOqE/hl+ph9Q
         RNPg==
X-Forwarded-Encrypted: i=1; AL+hErHfd4tHX/Iwg620H3voDazYMlUrEBggCWaZ3T9atFO4zfvtPJtjIORGzXDCJI/X8d0WlBXuI2YmyUU5kX7AzmQ0ywb5Hlk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpsFSaZ0h3QY2EqUbSmksgUIoQY0D/B1ZLyjWYIAE2XmEjwqBe
	rjgOMoToyq+FpOVNCkKKuhcCWK/WQ7A7B5rPrGyYaCJB7GeT9NvHvg07
X-Gm-Gg: AZFdTZc44zP0KSImI+IEitfIEsbJWXoWZkKiN65kBO8/8OIoIRyZdfG2Aa2Z4KB7kQ9
	bU79zQGb0fHWqTFAyW+UeRndagkDWVH2OsZCGWJER+Ru/2KBOk7ff7TvDhcZVUGHUkDaLyIfMZW
	daCIRWq2I9AuQNcQfnN/I/Cki/7JbmsB1C3i+4d6ZAnQosdCeS92jpwrpnaw0Vw/UQD5L1AZ2cI
	xKCksV6UtTrD2nK7AUZk7b2vDxMR37/ngG3lVukbK2sPJVlLm4glqPSjB5tApL8juJt9r8Pilgr
	EAfKwJPYAfAWAMwIxZH4qJlIIxTkiXFwDd3TdWnaIwfPthaACPFeKbuhwvmrPkyt1r0CK6BPRHW
	XwUTUp41LB6qNg8Zjed/UA0DXXEg1jeJwYnpYl/As5DAOLpTFlCiMlrAmFoON4FN7OAUavvApZ8
	gQKrSuY8GhkfS0T25dy7yZLTVWHtHuZXgftMFtrQxAOl5lX8kjiJVvujowM7ot6Eg5OdqJmEa4m
	361ccK/jUFhd3lHLvjfvZlNzjzrsd+Ubs++dGUH31VIiHvjqmuOKL+hl/JT+djP49hqCAy6SDrS
	pS0hNDZx7300Al3QJ+oSlg3zsVVPewrfhvLiH2r4R8zVWvNFYiYaT76kITqApZwPo9o/R6elxvT
	slpoZ6cAmE128q2+O09nNIDyx7FChIeqylhjnVRWderUJjuIQ4MVZYUvBVU2a8H4xwO0kNNRzZ9
	avZCq+R0WPtUa4ItSM5F1CdobT
X-Received: by 2002:a17:902:fc85:b0:2f7:62fa:c4ac with SMTP id d9443c01a7336-2f7722eb4ddmr247131585ad.41.1798636750022;
        Wed, 30 Dec 2026 05:19:10 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm221730825ad.72.2026.12.30.05.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:09 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] KEYS: limit the work done by nested keyring searches
Date: Wed, 30 Dec 2026 20:17:41 +0700
Message-ID: <20261230131743.1916-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A search through nested keyrings has no limit on the total work, so an
unprivileged user can keep a CPU busy in the kernel for tens of seconds
with a single system call. Patch 1 adds a limit to the search. Patch 2
applies it to /proc/keys, which searches once per key with
key_serial_lock held.

Tested in a VM on top of ec4bfec84a86, also with PROVE_LOCKING and
PROVE_RCU. Finding a key six keyrings deep and in the last of 150 sibling
keyrings, searching for a missing key, refusing a cycle and listing nested
keys in /proc/keys work as before.

An AI assistant was used to find the problem and to write the patches, the
descriptions and the tests. A reproducer is available to the maintainers
on request.

v1 -> v2:
 - Rewrote the commit message.
 - Also count revoked keyrings, keyrings without search permission and
   the keys checked by an iterative search.
 - Share the limit between all keyrings searched by one call.
 - Do not hide -ELOOP behind -EAGAIN from another keyring.
 - New patch 2 for /proc/keys.

v1: https://lore.kernel.org/20261229164916.46379-1-ihopenre@gmail.com

Lee Seong Hyeon (2):
  KEYS: limit the number of links a nested keyring search looks at
  KEYS: limit the total search work while listing /proc/keys

 security/keys/internal.h     |  2 ++
 security/keys/keyring.c      | 15 +++++++++++++++
 security/keys/proc.c         |  9 ++++++++-
 security/keys/process_keys.c |  6 ++++++
 4 files changed, 31 insertions(+), 1 deletion(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

