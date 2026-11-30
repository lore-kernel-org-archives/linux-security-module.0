Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051895;
	b=pg1wiKG/yuQDLuydiCqxP9svdk/UwiATpc1GhZxvB9ZjhlU88Lj90Jv6lL80RaLw1lHP
	 UF1xeliz7T/AqqiAE8N/znaV6VFoxVDa5tiYujAEicLBvtOBt80hJKyvt92dItEFbz+1V
	 fNRwGNqFCxJTDjlbZZvHIpx3ASzT/F85PhYA23pQfjCDa8SuHX3yjgESvL47HssFkuuvS
	 btAgWp7blGlZld5wTANt8ibFqc+vj08AY7Is7iYIJqDD2vw7WDJt+IZK3cQ56tDlsWW1s
	 3FyXLyVeDMYVQER5iuxH6Fb9J/nYHQTt3d53gCWVxc9vQX9ypmu7JX+Zu3PKbDQ4s+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9ZMs8a/pSVQi181ivpGLwT3mNEpTEvN6AFcMte2y2wE=;
	b=fOV0hVFkLrFLJlzBln5k8xJIOHq2yc40mZ4c9QEaaQ0wmfx1CxFUGfkszqRRlfcVuA32
	 fqGJG8WUa85/+caES3ss/xa791LPZq8WuXGUQ/tCx5mDoTYt8q27QgzqZoBtvdghWFKio
	 9zOqR1eDraojuQciz4dJGW3VV/3hHHlz6FE8LBDSY1AFssGyM4ddiEy7TmnKTE5wsJVJD
	 XsgT6xHPxR5xKV6HR3sJ57MJEuLHDTGjetqfzpM5h0KDGKdSW7NVpYZHRgehVFgZbYK0U
	 28D3kM4jpxlHLWZeveRcRFgwLaxgGwMKlgi/J4QeqtQE1sgg65GesK7Qhcds3vMxsgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JCfu/QvK";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A01606A31C
	for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 15:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A01606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCfu/QvK
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so4016366a91.1
        for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 07:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796051894; x=1796656694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ZMs8a/pSVQi181ivpGLwT3mNEpTEvN6AFcMte2y2wE=;
        b=JCfu/QvKTEMkapZxyH1mUzjznzs2ooJpTJUG1ICOO66DzN7wkpbhL36dOkUJj2R15b
         iRn+2FtNoxmo1G4qCSvLqy19gW4IYxj11ANSHJ/6xtk1aUN7EIP2h4ZLRh1WbNdATUJc
         Zw3HgdWYnGdL7CBmb/zwSu/OZv9qtCoWmmZr9gQcy9ONi/XdC93x2vvTa+bk2bh7Fyof
         GYe5J/N5mV+ZWJ33bqJgtl6tk938eXBZmGTxHS6BQk/pYcRGBf8G4xGDNsONz39qMvxh
         aBY1wMxyJ+f4/LtW7wzHBOophI0bBzjLpC4aTzQGIzLPdQvZDS8GIbOrSONsLMRs7e4C
         zhQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051894; x=1796656694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ZMs8a/pSVQi181ivpGLwT3mNEpTEvN6AFcMte2y2wE=;
        b=rg/sRRXxkuzcVXRfSXYe2uhwyXQm356APq6rJ/x18vSJlZoWY4NRVNK/4Z1Y0OlycE
         4AmbXFF2iBdUAqYcGRAd7ha5zLWqPeeHwi1KgnQ1Wue/UjCZiNFhFc4ESPFuOOUb99d7
         IcyaN9iT6SZ5B2aGuc/M+Mc2vvQB6Ufcrb119IMKVbK1UMIwLW5oaCkeHj8CJFl0kQGj
         BxbJRPEVAOH+2VHkWpbFkYZHK/eKeOqUSxunHiV0zN5RbuGREoKNzBsXiHqh3/S/r5mf
         VQrmD50q8cvcDJ0HRDqfPELcjHwK554i1HJsxgwoRZ4/G7sq8QxA4xVA5kkgzsswWO3J
         gQvw==
X-Forwarded-Encrypted: i=1; AL+hErFTTgYnJwN3HRANl/sdeygmA/oxI2sFqSvYUNkdAXTLcMRLEgGkgijfNluntkWC+P4gxWqXD4/FmJbSRX948VXrHAprxe4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jg7qC6M9O2rw0IjELLIGoPb22dohD3W+tmDbWONxi2nIdQVMh
	mmKIs2Akvi1ZC/HamzER6z0sQSW39JuScQbazP2LP+3/wHHbOaAg84wPEaXyew==
X-Gm-Gg: AZFdTZeoSsU9clD7/qVjKk55gcuH4pnEUofMw3X+WfoJ0i1m3zGKjctq4LaFjDxjh0N
	ODMcMQnDRXU7JOkcXAKmpwmaM4ja0XgmAzphesiDiZ5LQZYocZ16P3CFpr36SW2IGWgBhneCEzn
	TyiR5aczfLCllKC5nsOQzadDJkKQlUfvKoH2xeO9hfl2HCkAbk7HmJHx/f/iJp3feM+x6RlAegW
	3lGKMEHF6ug3+1tTlprg8bQJptw+ioP1Wuv9Y4gbonWvm53u/gbgp/1mdrwhOir74rJTvNnFHrt
	LwCQWiMvIMsIql5adreHttuGuze25g+5zk8O1LeL6RKM0AA+KFHVJ+czMxQ7fQSUJopPks0I++u
	ftttrOJH0IuHA9gOssXhFf96fov4hF4F2+hCI0sZd5M3XqJDvVutVslmgtUyZjjKVW8SNRmxcTL
	rF0Yi0CYGOZoyhE9ksXJGa9FSWDT/x5krYSMCxDP9EDz5JYL3Hm5ZCnDYAxyy7IXTIE3uMrFHHs
	TXlCafz/VPpX/uNvq3n7IYntufnmuJ9mGFowVYq9CX68cfMKq22Ph5SYXnSEF9hlFOqtZWo5ynt
	iWZzAmiT2EyTi5e3K7GR35f9TYhuDPdVFSpteiC/Bb0MtaWOb0x/43DZNFQIAgJnjZYA06s=
X-Received: by 2002:a17:90b:2701:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b41c7b6809mr30372029a91.4.1796051894211;
        Mon, 30 Nov 2026 07:18:14 -0800 (PST)
Received: from localhost (218-35-178-218.cm.dynamic.apol.com.tw. [218.35.178.218])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm54833941a91.13.2026.11.30.07.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:18:13 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Shuah Khan <shuah@kernel.org>
Cc: Serge Hallyn <serge@hallyn.com>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	Jann Horn <jannh@google.com>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/capabilities: test_execve: drop supplementary groups
Date: Mon, 30 Nov 2026 23:18:05 +0800
Message-ID: <20261130151806.4145762-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111164645.260593-1-lylin1023@gmail.com>
References: <20261111164645.260593-1-lylin1023@gmail.com>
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

Hi Shuah,

Gentle ping on this one. It still applies cleanly to current mainline.

Thanks,
Kurt
