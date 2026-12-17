Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527517;
	b=nIzrn8Fp5jkqCuWQ9wjg+NW3n/cLjmJA+iK8zBNtRdN/NYc6LkyAZc6wI+X5FYo5MVey
	 1F3FBUrv1r1X9GX/5rn7iCkdYK0NTbj5+57HBRAILRPIEk9aYOB/E7uSSVcWR2Z15r72V
	 f/M1A1TaqAu14tKbvrYr8idhF2zC+F1WsixYQCqzKYJwCXDxXx0jDoDoZ5t7Mu6JxBVrg
	 3AG3MrdeW+l42i5dZA5zJxz9PEqof8oWUzWcpW3KjeT+1zBzR742MoXYDfnY7OQOhcMUp
	 Oqu3eV/TKQVOPQ9Y/L1vlw/0G8lC/526ufQIAeVmg+eMx/bYVb0pGFufDK9DWHf8QyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Ks2XTvO06YfX7YDrzxzB4wJGpEQB9w70Zn5nhr7F4dc=;
	b=eTR/PwSOkI6GKFARtR+12vQjqc43MbyZzA8JJwnM0NbMq8yjlTI/erTZTN1Lgi50xDAM
	 SQeWzrg3GF7fxv3SejMtngrNSbVO5RboNsEa6kWuDjRKa/nBBBfpeSzjlHQ7haO3TXGIU
	 Xl7UIrbQBd3dd93vDpvsx6FL0Dcl3g3q7MeytGLu7B6lvHP9WEdHRNFEbYStT8vMD8IiW
	 r/elFZuiSakIcQRf7MMeE8s4PaQBOU/iCAA4D1ZlLEQtjVd251urdhVxiTtvcvkIWHpOG
	 DqxNEJU+RCzsafCQuc3/DkhIyahLwLnQ1CZW0HvR5Ny8dYEo5QjNCx1Om0z9Obgm2Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMeJiwHX;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E39C606B4C0
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E39C606B4C0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMeJiwHX
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so6487795e9.0
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527515; x=1798132315; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ks2XTvO06YfX7YDrzxzB4wJGpEQB9w70Zn5nhr7F4dc=;
        b=wMeJiwHXO+0KTO+CL1bBBXIb9IcFDE8Ag0CEpWCuhGSA68AH9l+bTpFyfTBj9+89wf
         3Kl5fnNozuX31XfqYJuNCO5SGpRd4XKh3Ao62BW9Rs9ArmlR2Bj4ya6HRU8GvtJfNvPq
         MvET1wohf1tzQYi+0uRReRJfhF75eFMYnmNcgdKxMSgGtTA3Q3ILudHZyrtCFL6tXvtg
         Q6P9XBi12tilLkBAV4WNl96Mr7SFqw5ABH1ISR50zMVJuetZ333df5CmJETrPNQNfx+6
         MlWiBy6Wmh9DLsNJn4gVaXvz2QgoPq6g5wuPCRHXShzhkbYjzXfPSg1+jK1+3h+ph3or
         HXOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527515; x=1798132315;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ks2XTvO06YfX7YDrzxzB4wJGpEQB9w70Zn5nhr7F4dc=;
        b=qfsigg5IaEKij2QyLxpBLLvOBlfZhvRqmNpa7x3SFry+i1ufGRd89JWTprGZ0Ful59
         bhL4+qcLAh67jKaL4AbKKSsrQrPYxBem1En2WBIYI8u0dYmIXO26e4epNcyzhv7x7w4d
         H9JUP3AHx2lc88W+/Vae/GA3QAz/lSjNT0CNitinXFW2eN7EowAmXwxTYI7bH3MPEpsM
         NK2qoi/2VjoKDfp8su48D7uZWZst4LNQ676ybVjWNtbV6MMumsw8/V4J8m78r4u/+/wn
         J5Ox/S0Im2rK54BGHfQnHRpP5Lu4l9Akr8fW1UeOG/tIuK8AWINUc+jIlP3ytHycFv99
         PX5A==
X-Gm-Message-State: AB4q+uFUXH52o3Lmo+0j56+m0rNpirtIU6LIOdzfqmQbLa1XzabGdegb
	nwjeeAtWrGWW9a9etZ/erSA7Eedhe12FIKxcPYUzKdOMrPwtqtrmKbX3
X-Gm-Gg: AZFdTZeDRDd6sXgO7CpHedTlEELBep6JoiiF+qtnwbFZLGzE52eqUmRat3Hzk4i4DNr
	B+Bf9Wxd42WA+2v9GENejDS5Livnz4rDsDjlfxwxg/9UupupSLAOyusWozuxCbhqjhd/N5ZuodB
	i2TEVu/DrHXxYBu1sgU8YVk0prmHp7YDZ9vaBI2+cEWw4bVmtpCTVvMY86DuuoB9iBHdlDkzdL/
	rC4nzqczpsOvIzv3eNzZNYUR/qlw2zxZTaWIC/xRX2sFkTr0tgYd3A+nVMO57vjNsUdgokKDehy
	+8VodRAJMuhxrot7lZKOskFmieDwT8Pgkko8gI2TOZkzbkqRVBhP1+Qvk0YVq3SBE9yQobvZMa3
	ZG3CzoCa2hbXvcE+gLPsIxWgcnLfk6B8D2/+caZc4I0cSocKDVZ7urTFYENIW6NK2q3ci+UgVrI
	e7WgJiHTa1R4pQe4vWTLRYOHBpuUwnG8fEAvrnNOb08ZjoTLc9P9mgqJNFpKxvKlC7tN6CDVKd5
	cjv1VHowgTExaraM8Iuh9hvBxrqH47nsxfTVorC86p8oXLEUcgzyPL+T8igzyzu2ySz9iVwUCu2
	78dbgtjimQjI5ZHj30bGrFwZd/+z0nq7uTCCNiSSMFas1nQzzBwQD+vwbEbL0UoJMeTvicvIUK4
	=
X-Received: by 2002:a05:600c:6308:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bd9e0cc8e0mr45298435e9.16.1797527515413;
        Thu, 17 Dec 2026 09:11:55 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm13271112f8f.43.2026.12.17.09.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:55 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:08 +0100
Subject: [PATCH v3 18/27] selftests/landlock: Fix regex_escape() error
 handling in matches_log_fs_extra()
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-18-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Use a more conventional error handling interface in regex_escape():
Return a ssize_t, which is either the number of bytes in the output,
or return -1 and set errno.

Before this change, the (log_match_cursor < 0) check in the call site
was never true because log_match_cursor is a pointer.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/common.h  | 20 ++++++++++++--------
 tools/testing/selftests/landlock/fs_test.c | 12 +++++++-----
 2 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/selftests/landlock/common.h
index d26002a8ee16..d96c1e2604df 100644
--- a/tools/testing/selftests/landlock/common.h
+++ b/tools/testing/selftests/landlock/common.h
@@ -279,11 +279,11 @@ static void __maybe_unused set_unix_address(struct service_fixture *const srv,
  * Escapes characters that have special meaning in POSIX Basic Regular
  * Expressions: $ * . [ \ ] ^
  *
- * Returns a pointer to the NUL terminator in @dst (cursor-style API for
- * chaining), or (char *)-ENOMEM if the buffer is too small.
+ * Returns the length of the escaped string (excluding the NUL terminator), or
+ * -1 with errno set to ENOMEM if the buffer is too small.
  */
-static __maybe_unused char *regex_escape(const char *const src, char *dst,
-					 size_t dst_size)
+static __maybe_unused ssize_t regex_escape(const char *const src, char *dst,
+					   size_t dst_size)
 {
 	char *d = dst;
 
@@ -297,21 +297,25 @@ static __maybe_unused char *regex_escape(const char *const src, char *dst,
 		case ']':
 		case '^':
 			if (d >= dst + dst_size - 2)
-				return (char *)-ENOMEM;
+				goto err_nomem;
 
 			*d++ = '\\';
 			*d++ = *s;
 			break;
 		default:
 			if (d >= dst + dst_size - 1)
-				return (char *)-ENOMEM;
+				goto err_nomem;
 
 			*d++ = *s;
 		}
 	}
 	if (d >= dst + dst_size - 1)
-		return (char *)-ENOMEM;
+		goto err_nomem;
 
 	*d = '\0';
-	return d;
+	return d - dst;
+
+err_nomem:
+	errno = ENOMEM;
+	return -1;
 }
diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index 80c8b51981ac..e78e1483e7cb 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -7505,6 +7505,7 @@ static int matches_log_fs_extra(struct __test_metadata *const _metadata,
 	char log_match[log_match_remaining];
 	char *log_match_cursor = log_match;
 	size_t chunk_len;
+	ssize_t escaped_len;
 
 	chunk_len = snprintf(log_match_cursor, log_match_remaining,
 			     REGEX_LANDLOCK_PREFIX " blockers=%s path=\"",
@@ -7522,13 +7523,14 @@ static int matches_log_fs_extra(struct __test_metadata *const _metadata,
 
 	log_match_remaining -= chunk_len;
 	log_match_cursor += chunk_len;
-	log_match_cursor = regex_escape(absolute_path, log_match_cursor,
-					log_match_remaining);
+	escaped_len = regex_escape(absolute_path, log_match_cursor,
+				   log_match_remaining);
 	free(absolute_path);
-	if (log_match_cursor < 0)
-		return (long long)log_match_cursor;
+	if (escaped_len < 0)
+		return -errno;
 
-	log_match_remaining -= log_match_cursor - log_match;
+	log_match_remaining -= escaped_len;
+	log_match_cursor += escaped_len;
 	chunk_len = snprintf(log_match_cursor, log_match_remaining,
 			     "\" dev=\"[^\"]\\+\" ino=[0-9]\\+%s$",
 			     extra ?: "");

-- 
2.56.1

