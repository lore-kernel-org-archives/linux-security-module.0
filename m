Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527508;
	b=wSQP60iiohx7sLFcVCVTtMVaHv4yenPtzr+pVBPihvhPR6fLrho8mCMppi5rUHeoMvng
	 867BilQfuItki6LWKRqC76as29cUH5vL7xVYuml1sJp2gXOEkCpbjdTsZKiqsMAoAZ7JB
	 C8VqbpbLvxcsCDCU6ZElsKl9tdcaiG93QYpEdlX0ZSKRozLlzTVUPteO5JvEDAwC1YDSG
	 YJ6LNH+x19aH/1aEiLILpRBpg7BT6FJg7a14ofdT7DsprSG/DTRoBQRNL5lkYY77tA4r3
	 1FMkYSOAeYs6NIgE1ilEGm51oatC/Ww+QY/706WfDNUfl4kA1KB+gv+hSD6sedi5C6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=5Ha35wBepZ+sgP84amq+onSSyd+vNRMQ8RL04BYpch0=;
	b=H4PIKb2V98a2Y5jZ+kGoaUWasBsnxI265OAbzIlnIpNSzeIGaa5j3uHceXAcoHaqCRkz
	 7Z2Lz+QzgaZwnhKvm4JyJteZobn6e6k9DUa3zO/+ZBTtPFjOvn7+IPSorwbKo/e4gvQW7
	 FcaVZAsMg/HtD3rl06dzE5FECLBR190cS26+0AvCRbLvSbD5vu/HxjqXaKedOu8G0j2hW
	 +WVdRDVUejWYcEPp+lJo7JaUrTjvxQkKQ04eaJZQ7OIrUZOpdmulPaCorXUifFsZImmeF
	 aP4LTUb0eBr9QLyuLko2s3zOLnPxcTndtI1b1c4SjVXhW3ojXMpmxTOnbP3vPJ9WHbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XUSNV1e;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E7760A5BE2
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E7760A5BE2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XUSNV1e
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso503131f8f.2
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527507; x=1798132307; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Ha35wBepZ+sgP84amq+onSSyd+vNRMQ8RL04BYpch0=;
        b=0XUSNV1erc11rBYUal0ObNxTa30d8NRYw30SisCxGlK2s2rExCqqt7Rl6tx2aENZG4
         WX2DXc6nmzybr5QXFdmXfY1J+s8u0rwXGpNPl03DdLdTYClr2FmOOUHV1E7KQswTDP/v
         Ppyww7twoGhy15bbckrNBTu4YfJSttzhKFDvFH+cTmGfH96D0s9d5iVzbHWuHbkAzZgv
         u1jtxEhQynBQzpLTPZUqQ5YNxg3RWqZzIKHOlnV6FieNuf9oO1GYifjVYY5UkemtlcBZ
         92Km51VlR75vylbFPtVtp47JKqv/9sp/vF7z3mP/JGU1P/G7YhISRet+rqCVMmbMNgvg
         jOcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527507; x=1798132307;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Ha35wBepZ+sgP84amq+onSSyd+vNRMQ8RL04BYpch0=;
        b=hNnI5848ckZdi7ImqAyDuE4rf1SqsiwjIkMI2SaEtdu6WIMA7bb5k/yBtnPzFBp5ue
         vZ1V/iFeqbBb4YI1RUrJ+mKAALBjQEzSVmSafpjSoyuAcFRtXtKU6vxExUdHMzRH8jlw
         ZLdm4mZFCmR2aSO4DVJsITMZT3TXVJSlXBvIMUN/VbfxxIk1PhkdnX6JAJWd/TlSvGVJ
         ckEkqcIUwHoc5Px1Qdddck48lGKzYdpNf6xpC9WsO8Uo//lkg+YPiD60sG5EVD2V5O/Z
         9PKgzgZZkjKTBs9RHQGvtGCaWXKF92E2zFRvtaYcuLPxQiUQpCn5KMEMqeWBTqOK/WcZ
         tMEA==
X-Gm-Message-State: AB4q+uFVQ1oKLYFdsHQJm92yPBvkzKPl4SOxGJ489xJeZVR1VuM9Npjt
	RlQ9j5xrf27PU0iM9R+wjLhrL0qxHprhv6ltlTaq1enVSQOlBcHMietZ
X-Gm-Gg: AZFdTZcjwiEdva+NY6f6C/XvZnyBL4pz5xUZkfDtG2iYHucFSwj3ndb5+Rjo2X4qmod
	SLKIAhi8NExH/Q441G7To1h9A8qvMTMeeuvyjbM6huKHSbPNr/f4mPFICjmLbIZPGX7ggwgiYbs
	XZV9vdnU8XWVUVTOfaQgqKuDBZD7XvhwbK7OZtzqqIU/aaRugiNsEd4PQVIL7xy9Jg522iH9sxK
	tyzAlLrGUCDzGVWC8Iq5BL5VmQX6fGmilsKpPiNfafXMYWxvMSdVmxir4cH6f9INb/LrxZpX8Dn
	SoyCZyevQJifvdIa4AhyvhqSL6sXDrmSoTggaW4bWxWSoKNetnL9u4TQbsqQ9ldO9I+wwMnw+ZZ
	0C/Z2wRzQjbUVRtyy2wWPk+hIiOC1kXN21C5aGbIHYqwZvMXpBaYbG0xrEN+R5VqgtrHfzk966q
	of5/5xuIevjgZJ9iker4y8Svl7QSikhI9XiX47ZmernvuvSUdAmF3aqgJ4Au20QKqojS0h1v3Gh
	F6mPmn89FkPjuZgg+YqDuMOqOdU4zggHIws6fue3J5ZY0LjD3pnM+o+nQdxaVCN+r8H9r2O0/Be
	P48s7OnPQTOU3mU4h7Ltfphn6sLDklGixyMz+d3w7fwD5ke5lKltPp2swTf3X5PUkLX2Rsz3k74
	=
X-Received: by 2002:a05:6000:644:b0:4ea:70cc:fbdb with SMTP id ffacd0b85a97d-4ec1e9f0900mr4284451f8f.52.1797527506732;
        Thu, 17 Dec 2026 09:11:46 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm14853636f8f.51.2026.12.17.09.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:46 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:03 +0100
Subject: [PATCH v3 13/27] selftests/landlock: Fix memory leak in
 audit_init_filter_exe()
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
Message-Id: <20261217-selftests-refactor-v3-13-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

audit_init_filter_exe() does not free the buffer returned by realpath(3)
when the path is too long.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/audit.h b/tools/testing/selftests/landlock/audit.h
index d428ce802f49..1e533b4e26db 100644
--- a/tools/testing/selftests/landlock/audit.h
+++ b/tools/testing/selftests/landlock/audit.h
@@ -507,8 +507,10 @@ static int audit_init_filter_exe(struct audit_filter *filter, const char *path)
 
 	/* No need for the terminating NULL byte. */
 	filter->exe_len = strlen(absolute_path);
-	if (filter->exe_len > sizeof(filter->exe))
+	if (filter->exe_len > sizeof(filter->exe)) {
+		free(absolute_path);
 		return -E2BIG;
+	}
 
 	memcpy(filter->exe, absolute_path, filter->exe_len);
 	free(absolute_path);

-- 
2.56.1

