Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756005;
	b=qdDjMI2P+8rLKAAbap0EMNCjND34h4c9zG/FV7yshmfUgiHJFNMZZfUu4OmYU4jx0Hu1
	 S1V7MLl49W3R43owC7O5G3TIrPY6DB6uNFzPadKhnuDMiSBI8eCecmkzWwBaWGtknZaFT
	 KovM6Ne5FCnu2fY/uFgZv25p33+Ly5jn7/E8zqF3eCxJcTCxPJhUgeR/I28jV2fS6nuI2
	 1LvBwsXQJMC1D0wQa922jupd9pPHkv+ql2Gw7AtyLJBFAC30AvJoP80RyTPKrzJ+8awdX
	 WjikgAqTfH0tCFMevAFTlQuq5TElHzu54iuaKavD20Or+C2HRK0DAX1BTSrwJkkHH2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
	b=uWpLrtOrj1G6JG6ZW9jcO9W8QzVBTUMZF/2F7fZGAzzX7AiRS/8tujYv8gSc/yVjPudy
	 hJDU9OFbsr9/2R4t+LNlVNENy7D60Qo2eBpH6YD6cZRpNTJJc17yWq2deeTClki098t44
	 YXcmwaFmrYkXtivUWPyWrBoIBTlFzxuwflUmmE28/Kvtv7mwe1akmXcoVBkKW96PMPFWk
	 wpqV4F6BZWKDSJyd4lJjoJ0Flx6S/7e+R0zz+MwbgVlNlLjl3X9qoxosovM78O6ffRwC5
	 45gRZ1TGqIK7aOY3tJKaq7qiRXsgd+b+ud0wB2WZx2TYKaAlLNgjGaAbNNDqXtxy2Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aD7o2Yh4;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FE4606A685
	for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 22:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4FE4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aD7o2Yh4
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-734e9f2ab98so4949447eaf.3
        for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 14:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798756003; x=1799360803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
        b=aD7o2Yh49FeGy2bSG9znSNAtz7z20pURqmYBBxcoLzFqxaORpCChn/4SNDFAIm/zSM
         /mTFY818xBnJrzL11OHNGtRXcFZ3zPnNBtdHU1tY6pDosxY7HIVeH56FCmev+bpl9DU+
         jmXwHjtFbEYH3SlqDjV+OSxqv0RsSEutBHbF048MfzOdTeHr5ijOC4hv3DfqBHBr1wQx
         PV41flhcWDfIdXSPgGLSGMTAzlJUzLTPaq4G2E/FPlR70ocMvmPuS5PjUySkE/YfCR8s
         F5XuqH3t2FJ0nYXLxDl8igl9/8j5jN6O7AHiNxu+k8dx7KMPySCopzOYuZwdo9UiYvov
         n1Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798756003; x=1799360803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
        b=XpjJSIcfmoDl6qhr/8S+IVhDsOSLyIMVC3cFaQV9ymGGamBKfPT5MOpx212tZVHYhv
         KUYGbGiFUPxkocerLoMjpfc5brqWPD3sUJ3RbVymynkdimXhgUr860pPXuxwpSFjLu/z
         laodX3tv+dMexSehk8wWY5Iwq9Vw9DVjznIGF/bsq3AVd0GtO0zsCG/NvSSSrwEjW0tK
         wjOSjG+7+ssoVfiUfnE4VqsgpNLeReFoHf4LmPI7Kcjdx+fHzJTSIvwX866JwX1eQoJ5
         YzxlSlODEThYdcj+tTHYcnGysdOHFvh8JA3CjjLZfAVXYqFUcke/Gi7kq0ckvYn6t1Fw
         q82Q==
X-Forwarded-Encrypted: i=1; AL+hErHipHHe9v4S3h0HBUqHNmGB84xzFtSB8r2FU/9AKekDjGyAAOkvAXBkCddH2vPwi2nmjWZQH4Sy6wKPgGlosoWf3XuCs9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH41ACuoseYL0zW/gOd28DoI1izwDua3/WCC8pQNEtEWKPKJto3
	kQPoa5pEnK/inSNKDFF60UcZ98UbrniZrtZ4QBsmZDKNAaE4TssIQx3p
X-Gm-Gg: AZFdTZdjAyX4TUgkZ01dB0dKFIN171Td6y+lK88Obmszm+tx89rv2Ysuu5b08/mf2lH
	Q71+D13s1OvCGny8+FKEz1bwQS37jcq7J0peljfraFoSDrAcwEboPtmeA8q/9ayGkGvsLO1JpbG
	4/PQWteLwkMi0iyjJCIa0gltWDV49sJEUxd55LXZO6kSUrm3cb8F92eIEi6B6z9QbFv3XvvxzbA
	Pn/M0lsmKwfRSDRHg1g4ZT0G+9d/V7PD5vYuHzbdIciKRu6JdF5U0wR+Ji6BKSBeyBFtFdU6hu4
	1iKo7SWpnT2P4cpeHpk+r4hgKaNEtUlY/4mue2Exdh8o0dWY9b3Yt8RBIs1WJBtGfmfNHoNAMQ3
	hL1qFPiu2GVwDcUg6f6HNSRnveBnzRNYzNJ+Bu18ep9EJfUNgUS2G//0JOSiX9ac/LUlgqcWkTw
	2mBjkMs/b6c3pyeS09Tn09MnHPHydvbXHEbNcUNff233JPnVjUzdqdj4jfQI3gOZr+ygprtyNFJ
	s0wdm2fZrqmH1wJZOeZbYuzXUxUoI8ZlscrOCc6By1itDx08oB2P/5gVC3vWBaL0mP4aU/GdWbc
	AbA9KmOFJ6jPH77ksv0bZdRXSvUvVJUBddGeZAm+o3V1cCfjB4NbYGerVSdJBBLZGo+ccTKGmAw
	fPmoC7To83wrDv40M5A==
X-Received: by 2002:a05:6820:201a:b0:725:897d:d877 with SMTP id 006d021491bc7-73ac7113273mr21671544eaf.71.1798756003538;
        Thu, 31 Dec 2026 14:26:43 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm26027079eaf.8.2026.12.31.14.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:26:42 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <serge@hallyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] Revert "userns: security: Inform LSMs of capability check during userns creation"
Date: Thu, 31 Dec 2026 16:26:39 -0600
Message-ID: <20261231222639.161011-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>
References: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>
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

On Thu, Dec 31, 2026 at 07:11:17PM +0000, Bradley Morgan wrote:
> Huh?? What does this have to do with the bug??????

Nothing, the fix is 2/2. I only reverted this because nothing uses the flag
after that.

> NAK. This will have a user later

I can drop this patch and keep the flag if preferred.

Thanks,
Danish
