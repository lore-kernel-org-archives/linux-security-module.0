Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329825;
	b=hK6swOEEhPeClwsrZ1StQ4bsK9LKwdFYMATYE5U1QbVyLDJoOPz40+Zq41O5UFJWNDzf
	 R3lU06/zJ00YW9WnzNzJLXSri81iENM0qzSYQzAeZ/FTglcuH0gTsrIO/5m7nNCnbH6sr
	 w9KRzf7GDeuJvC1QAEzZ/R6hywdMrqto9AxkdnYL/k+/LjouCaFoYKZFepi9U0ZrpYmDA
	 B8wx249ZOl7SWs1UOMmFxVSuOHJAxPKGRHIoeHUzMiCgE/Xfnv+NleFBpWdZtcCKWNFoK
	 RWQ9XIYKK1QeCHIcsyqPLIpT0hGp7gtymnN56U2DGf4Jh0sG3md4naHmCzonzm9BssA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xqTB0M/G39OIdAfBLl7b1zGbzZJVZvIkAGk1iuObxPw=;
	b=hXpSVQl3G3MyAGaQX22tIeg1JmpplTpCrwFjqa0vQ0sfdEvBr0ur47sDWq00ktjcyj91
	 NHvj61zb51VVMt3W1hHMt7Km+RvIvBPxgeKNT3lrrdS4AwaeTbnmhVHIVl2YNlLu0nhO0
	 5MUG+bXuxbE0JKzvo8ry99Fka/8A8T6C8YcYf9qFpVJaAMFazvtACzqzfAk1Od2e6q5Z7
	 4xvBi3iKKxqgOWm8OlP/ylmtnj7oUq8zm2BFbCw9VoYF+IxR2eBZ+kbEYLnA1qp5fMCG7
	 oyUY1CXe5LwuXpHbrB3/yXaLBkcXLmqiPidcACk5Lh7QJtbH+C5oxmTBS1HLhwfE/Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="VDlRo/2u";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98196606A32D
	for <linux-security-module@vger.kernel.org>; Thu,  3 Dec 2026 20:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98196606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=VDlRo/2u
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4395d31228so56095566b.1
        for <linux-security-module@vger.kernel.org>; Thu, 03 Dec 2026 12:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796329823; x=1796934623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xqTB0M/G39OIdAfBLl7b1zGbzZJVZvIkAGk1iuObxPw=;
        b=VDlRo/2urFv9dWPpfs6+yX5U1Q9fUB8n3w36dxrDGqv91cUnx7I2TP29mhUHBy1uxV
         1XiUL8ZiODnsAe2TLGP10DiPf7SrALQmWs/paFASk5Q6GTxO6XhQiLZ/7vwXPbQl37/F
         bJCi0l83ATNHOIi9UnHmMVFr37VbQxh/rgdZw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796329823; x=1796934623;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xqTB0M/G39OIdAfBLl7b1zGbzZJVZvIkAGk1iuObxPw=;
        b=lU4wM/wLoCjUHaKgpPTkzOJaYJvd5Bs3Pya6SotVeIScuJFwcxiAeO9KIRnJl71VOl
         Elui3wWghrnGx0SW3jJNi3/G5FJknqonANuRtaotGF/eOvm5nd+rOTft/45aGhWE6A9j
         crMxomBk4qOuG/9rgmfv+wS6oUjN+D2gP6OcyaHDQRmOuIyqDcMivioSSfSpFrFgyxc4
         dDGrG1OzZUqSX8jfCz8C0xkxLChYKi1/xLP0t8P7LaXa/QpgR9yFbJo9c03cH5lMSEV6
         tUqpZVb5SpYPFpL6wA7oXS1Engqy+6c/pfHZ1Az0OC/+oTJYLL8tXLoInOOAmgolpPdR
         Obpw==
X-Forwarded-Encrypted: i=1; AL+hErFG+69EaU+2Z5ytPKA/i+6Hy9FWdc6cPOU/VXmrJF6H+j/ULU86SqoOn/QUFxOmegSlmbx4aSuhmwQTkYXJ0aWmJPui92Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Dpse1lE6ayKP9eqQKkXmGPgyx8pwLrp5/7EGt4XvHLT5udPYE
	/DbnZ03cxfKszuL4jSk+BB/x1AiAV9dUvIfPS5Ee24RgSWIlJUbqSLf4bioA2QHEQ97OBo1Hg58
	J/tF9NR4=
X-Gm-Gg: AZFdTZfZVYg89N4j+5liraDC8jFy91NViLSJi4qwofFH47WB2tZfMf+WUhyLFpmuC3c
	lHZt98boi00IAnpHJ9ctJpBQPYdXzQxcGe1eutIOMPLNPVGHQOT+mPTHQsCtLwc+ZNhrrcTXmvh
	5GiBuJc1uc6X4DWa318yFKZhTyuTzm+J0JLYPjXB8EcRALZAjCYdoYzW7ESFe1PBztTfU48SxOC
	TxENa3IaP60tO6Ms/L3Ym9XbtO8w35hwykGNtPKJL4meiNG/AkqePb1+ccmikqW4Q5HmbhxFxFK
	v/O8U7HsOt5UhoKOGCN/kJUilrjTY7ivVXrsj6ySJKfaTmu3NB4jqocpws0fP9v3CVUL1DNxgKM
	Lq6fKiBU0cj0txUoDgweqaN1mFHeb8+kL/CnZPuGrUdAOOdd5jxb6dqUmOuhIZeiv5gkuv0Wa98
	8IMCqkVB/9reJH1Vjsd1xw+NrQy30jpG3Y9RySEU0oiYLjGVZ6870klnBe6/mIDJA4oeUK55q+M
	/sOwxQWGoF3xdsEMTJzjI4eV3wtQLzh/Ta8YM063i6090JU+kuRSfoK1XCz5zpOc3LWgpcU7DVD
	PqSFKdgzvRwn/j+1D+ekCgIKjarHXAFMSEQDJMFXxRD+3zQy6EvardDL+ZRqV1pAkVCqfAH969g
	IOIA=
X-Received: by 2002:a17:906:b04c:b0:c48:1977:e1c3 with SMTP id a640c23a62f3a-c513a818864mr3043903266b.21.1796329822977;
        Thu, 03 Dec 2026 12:30:22 -0800 (PST)
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com. [209.85.218.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm21079166b.59.2026.12.03.12.30.22
        for <linux-security-module@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 12:30:22 -0800 (PST)
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c51d158acc6so56922466b.0
        for <linux-security-module@vger.kernel.org>; Thu, 03 Dec 2026 12:30:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFvVLttm+rZhnBUaSmU/kU1DzXaflnOPvZGqa7b2G/1IyfGfNjsiqEVDMBYzauAQ8nuQtGaKegjQbTb/FNvetBnnE0IQ/U=@vger.kernel.org
X-Received: by 2002:a17:907:3ea7:b0:c52:4e14:8b56 with SMTP id
 a640c23a62f3a-c524e148cdemr246181666b.36.1796329822086; Thu, 03 Dec 2026
 12:30:22 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203192223.1259240-1-mic@digikod.net>
In-Reply-To: <20261203192223.1259240-1-mic@digikod.net>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 3 Dec 2026 12:30:05 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg23T4sgfm0EjH=TKBmfjJfJ-pLp6-fySwFRxNmPzZNhA@mail.gmail.com>
X-Gm-Features: Aa3M54rLUJqBCMvgt4eUypQ2VyQQkqnG8LIm5SzeVSrOUmWWxfuqO62H4K7oxso
Message-ID: <CAHk-=wg23T4sgfm0EjH=TKBmfjJfJ-pLp6-fySwFRxNmPzZNhA@mail.gmail.com>
Subject: Re: [GIT PULL] Landlock fixes for v7.4-rc6
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: Christian Brauner <brauner@kernel.org>, =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Lee Seong Hyeon <ihopenre@gmail.com>, Oleg Nesterov <oleg@redhat.com>, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 3 Dec 2026 at 11:22, Micka=C3=ABl Sala=C3=BCn <mic@digikod.net> wro=
te:
>
> Please pull these changes for v7.4-rc6 .

No.

I'm not taking some random new core signal flag like this for some
random security module. That's against the whole point of having a
security layer.

What makes landlock so special here, and why would it need special
flags in the signal structure?

And I see another pointless "Link:" that points to the same
information that is in the commit message, but none of the discussion
that resulted in reviews etc. This is garbage, and I need explanations
for why some security module is so special that it wants to modify the
signal flags.

               Linus
