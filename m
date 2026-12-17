Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527525;
	b=mEnk5fcuxpZ8lH/5xLq7Wy4zH/+vprDcUltOtmpHrmQbVldcpyaN0Qx8JLDbgxSUCf9k
	 9b7BR57BKdkWSSLdl6Ggwtj0dIMcojE3Y6Yv5/nJU+Ncsi+e/ewcYpali0m9V3gXel1Xx
	 sabFPUpF+eKVcvyz7Ipg6KYBYVW3qRr2ZBzggEL08gH9onZd/tt7fVRi7ct6RWDmQvCfJ
	 WtUk/ViPcidO67zjYL3SFwkSMLz+KGxoxssYiYViqQdJmD27hcstgjHEc4NpeACNDV+ox
	 aG4K8M6Q2Ri4mqGkjNCAlWBBxl2tDnao1U9wzBN9AjlD10YhMojnXUafqaxk8Hx00uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=oDolBZtCFULh6OywXhcAW3ldxKQuE0RzuAcV1N/ZN54=;
	b=2F5bFYSddXEGuqG0YRFJzKgkNddqwCiEEgq7IXYNdRR8eJLBh59lF2p8PvN4nivTO+Ep
	 ybKZ2RG71SdlptsJmv0Z6vX/IV17qEipB2SLd1tZAO9x15SvR9rqQlpxJ+dk1Vx4dY9v+
	 1dnw/ti05pYQjcm5uAVi/3omOGxGjk4425DejjRATAVRstWnRz9qmHpXJZMGz2s5oNlpy
	 rgRrPpkATHME9JDnHxWDCN/JPnqcFdwdYHSOwobeKnpaxFRHZbF996CqYNASskta1N3Ji
	 XV/VbRNCEsKldgCsFCskGhDtuD1/NSxjiXbXiS6wmyYm574r7vuftfp9ucYdcdzx+gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4OTmxU2;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3DD606C087
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C3DD606C087
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4OTmxU2
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so10158625e9.3
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527524; x=1798132324; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oDolBZtCFULh6OywXhcAW3ldxKQuE0RzuAcV1N/ZN54=;
        b=g4OTmxU2TkMjzfULfHG95gGcTgtdO81+u1eVXgKe5u7eErjkqzwUU5FOuUI6jW3wou
         DHoJtlH35aUBBckhFHrEFJL3/jXYppuiwKrihq+Ul+Y2K8vv/Vb4RYSEiOcB8MKoi3bB
         +g8I0v0ffFOKCxISfuflfQlMjXp73EVpgtvvNi1YTY3Yy9A2+6SVcieZgxIvx6Ix467a
         ypCRuxyy4PJylq2weKoxRH7teaT0k54bx0a90l6++AabfRTIxGDOGKEg7zhbA9q+dKvm
         BdRJgkfTU+TFRBlIKnWGEPy4p03Sh6sCDHwP8o79dqcrPYelUwbsCBlW/zJjLCwHOj1E
         0yoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527524; x=1798132324;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oDolBZtCFULh6OywXhcAW3ldxKQuE0RzuAcV1N/ZN54=;
        b=RbdMTqZInYpENcdPkoMyb3Pg4R8eQ8ev45Z2Zr2lApS2MvLIZyzP5O61aXo9IVamwH
         t0OwUXaqeADU3+uQQ6Wgb9oLRCQijTPu0i3HvNQaEITsdqnofJI657Sj3IOP5hlrhAxU
         Gg1ggyJwueh+HErpadMW351Wx2OoLZxTGax9cY/2F557ktabVJRtA2gc0t/wYL8QaDJx
         eqt6bnHYJwwAQ0VQUNoUft5rRKrBsqm+h4xXmimiezheNRSqhnJ3oRW5nuwfCr0L6gNE
         zKL0+bwrmHTDaorZX3cF3ob9Q3rcQcPRZfnld3rMIFjB/1J44u3iTwwRiX0KvZZfLaRF
         xskQ==
X-Gm-Message-State: AB4q+uHFYNZGQKI2wPz+pP2AayIr+6unJJXUQ7vZOBReU+qVWYxFZf8m
	N6gP7u/eHFL2quD/xER2mLXL75RU1ecOnhkYcHGli+gvqwvB79iLw2TT
X-Gm-Gg: AZFdTZeBZvAJzKRYfYbzu0wyL2LUol/sZ2PPLuS0SxoN4cO+Jjc5VqbBK/tS0Qbtppf
	x3CjY3aLiADlH6AeSfPpqUgf+B3QdzqX8u4Y6zY109bJoP67fFA5dPIL432sP5KAsAN7o04LOk9
	h7Q5RdzdWkik1ZYtgY+oEAKPv1cQMwmwN4Xb66drGHwWkBcuAEXpFnM29Tbs+MrzsPAW+/nJ0K3
	dHxprWvkqk2Z5bg4gcwnB6jIpvXxDsibeFlSzZh73Y3hwIV4FSy6HPT3YE+ZX+zRhVOm/X3ex5n
	9blMBQoRIVV1AKSkOczvut/ey63t0VJZR394lX25KtPBwL8Lqs9gBKF5QasU7vYiYG2zup9YTzS
	coLs7cdXx0sdgjv+bFOHu71zHAIwNnCncUQ6Yg5ZlTNll/tgU6kATnXFojFAj6PQXG42C71TVwq
	ZTqdnjsXvBLPO5yeNIIX9aAia3V5vv6TpWlguxgS1FQmIfT4mRnRxmNY9sSzvtVXDog4WMdsfJ8
	peq/wREGlCueOh55LXJ+RLzzwSXO1/Cq6J6z/iQXwzwjGIC7OI0P/PX60RwH21GaB77vIGnNIru
	gtNYDsKM/C5Lc1E5fxOQ18A8pecAXx1/aSvUCOSWf71W4cxJBnXklZe7hNYfVoDbSlY1phV4J4k
	=
X-Received: by 2002:a05:600c:6748:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bd9e0b4b5emr41442235e9.18.1797527523949;
        Thu, 17 Dec 2026 09:12:03 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda368faffsm4985775e9.0.2026.12.17.09.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:03 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:13 +0100
Subject: [PATCH v3 23/27] selftests/landlock: Fix stale comment in audit.h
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
Message-Id: <20261217-selftests-refactor-v3-23-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

A 64-bit hexadecimal domain ID has at most 16 digits, not 17.  Size the
buffer accordingly and drop a redundant domain_id check in
audit_match_record().

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit.h | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/landlock/audit.h b/tools/testing/selftests/landlock/audit.h
index 173dcd1088db..d23bb2ad3a30 100644
--- a/tools/testing/selftests/landlock/audit.h
+++ b/tools/testing/selftests/landlock/audit.h
@@ -274,15 +274,14 @@ static int audit_match_record(int audit_fd, const __u16 type,
 		*domain_id = 0;
 		if (matches[1].rm_so != -1) {
 			int match_len = matches[1].rm_eo - matches[1].rm_so;
-			/* The maximal characters of a 2^64 hexadecimal number is 17. */
-			char dom_id[18];
+			/* A 64-bit hexadecimal number has at most 16 digits. */
+			char dom_id[17];
 
 			if (match_len > 0 && match_len < sizeof(dom_id)) {
 				memcpy(dom_id, msg.data + matches[1].rm_so,
 				       match_len);
 				dom_id[match_len] = '\0';
-				if (domain_id)
-					*domain_id = strtoull(dom_id, NULL, 16);
+				*domain_id = strtoull(dom_id, NULL, 16);
 			}
 		}
 	}

-- 
2.56.1

