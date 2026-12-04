Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=QicxJQOpguJfksEPdFjVDj/ORa0wfaPZxwwsueZ/Y2wltTMMYj8xSFHil6UYBJPlarRd
	 eHlxZatcSG6aTDE2LGid380DFp6hOONc/3WmM9M4QrXuJLpx6rtfuczlquxONNXezEQMn
	 WUBZXSdLF3C5Nqi8DLSGEq7AJjLjoZahJ0nJQO4XNHB5snz7TuZZ7gU+3VzuDXG2tOK6b
	 aydWFKC15wCgsj7FUmS/MthiiO5FVpblHbmsoHYbqrlHrUXp7NGRgTfOopj31sSOvA0E1
	 9hhbn76xodLenDadOGG8T2b/ziMuF1jfsS2TLEH0U8s6cVhtIKRT79LhC4XcVX+skqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=j65AqpX4MUnGefCsSm6YvBL1xXikwtczxWicDCfBmxIQyW/x+BEoR/y913mafBbezInZ
	 ZyMPgZjaiEZYcIgvIXGM572uAYGIH1hAz4qw1gigSazQpUiQFaNB7Cfd3YRsehNxN/YV1
	 8/YzrfI1O3BTGySh9a8gH0WijDBgu96G5i4G41ja2wJ3jLgOK13XLLRKD34TsYAzFRQgL
	 BM4NRhQFX6YQaMI0Gv8OetGUuqtke9OsJO1ZdiW9mmeqfo/vvqaJ4X+4XNaI+iinVU2Q0
	 cvG988Sbkl2DkYZ1gITGFcymnr2NNK22YPRKCjvt8sf6fQpT4VL+sOL33JLaXhLwE7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD9B606A333
	for <linux-security-module@vger.kernel.org>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD9B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c71feeeaso1723211eec.0
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=li5XPisHZojKZ3n1NL+I3d3DnIcxNcnl4VkUm6ZZ2d14LAgLpbo4/pyIFh1zy1e68B
         Pbvs7V7be+bHr1JXfvsnsgc3e441gS0zOIfGDcsevoyn98VyYJ2woNw81fWSUwM8vtRC
         rHjg1a57T9bwaOM4GH1lV9Dt+NXMoIbPb4MD2zhUBbd7z24MLON7di8ruPMKpX/j4nMj
         NfNfoDx7BZdviMQSFWNbb6kjD0NCHpKigPDQvKXfO/GUi1aizJGDLVwmMkvQtOatyk+J
         OARnTTTpKWnjiCpvUA4YAbKUeBV2caXA81XV8zNJqzwA3bJRFcBxmVfoKybDq5l77MpO
         +R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=SuMyMPj17qungQ3kwx82bJUVHmqJyKH2o/21HSQVu2UagGYp8R8iQHYCc61+Ex8u9x
         sCYqkdlZR9PreV4aMNaZhNoRi1p60ny7DsBbXbAXyijKzU31OvD3C29ebVvEW0k6YG+2
         SOfeJjM2WyjoI6yW4B//KnLMLB4Saozydf/tO1TJ8cqzZ2sdI+S++dRzVCdLb1nYwTQN
         h5oICvETaB9Ohfdqq7lPun01qs5wDgHp7c8qf7o722eTkqjou2xSigVflTbzx2zloxLv
         gKRMqdiQTWagrVE4WibmPWcIrKszHA6f4oKKbc7CMUcTjnDiasdgtMhQQGHZMhY/Ulyn
         J7TQ==
X-Forwarded-Encrypted: i=1; AL+hErFOyGyf0Em0wTlSq7CCiAs95qG/Q/ebGSiyec7Vav4OsT1FJmVZ8Sk4onDNsOfErepGzMacLDGUms1OzVqGx4NEvX8wisg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0UkjMA7MrpLWkZ58iuOBQL9wTQ6U/CNSWaVb7q4LHMZLZIhvv
	gCSfUiCbZaRLqlgS5TVRUo4azgfeJElGR7xy6Exf+6snauFBR72kN0M=
X-Gm-Gg: AZFdTZdLTQoXS7mW26P27ehz/lOIOuD7FM+XA7agmfIfoP0aA5yOYpckemyJxsX0MP6
	immO5Caj8qYQlCs+u7FJOQw1JNBd5mD6ToC5sIPuu+I6hn/+jy1idj9IytTneVaGAqiUJqHj2zr
	lI0wVT83FOMS/6Non5SPsZhbmV3Faqqs/ww9VpGvGj9nLCc230qteCjm1axH9HM2BmRjQ5J1tOC
	T3OSwWB+xV2jSv9zctmExFIN2qvBBUSZxVlKeagu0UsdDlfqH1aqrhVaTVd35evfPy7JZE5Dx6b
	4JL49C1NOhtzM2bQ/t3eFjTVreWryf4W/WIAOeOwiCvFaiPXP7nXjsEekppM6+pWEaBiOWEPIDD
	xUIyJjZD6V6Hw1//FBvdzf0jpcNmi9gQje0JnBIB+g/Cg7WfPfBLrhi55MiDNMcSCPIWaUOuqiL
	cwZzEqwCGjnaMaBG+ieDZ7rcvl3lVgxNwY4a2uO6dw47baHfeAypc58DTmEy6apvoiAWXIp9fvY
	IxDpUuEgUnBaXvPg0tTnTJt0JUWx8Ozkny7xRVPGEwsziUNDtbtPMFlbKLVAVxh48GBsNJuxCrI
	PlJiccs4M3t55SG05RVyD8NG1FabBRWKlH3juK81BmMgvVrCYcCBzFOQ6RYpUA==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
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

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
