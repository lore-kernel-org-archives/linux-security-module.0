Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796421748;
	b=MC7ElZ8hJ3Au66E2LsUJCySADJhIIpuK9a0MjK1PpPZ45EYrhAATxBgkasqVOdvVqtKj
	 pVJwwBFe1B6jcTLZVB4z3qBjM6wF1H4JBynZvT1OMDlE/QcXlG26VsXv9U7dWKiiWpRT5
	 ADH/NX2Iczw6mtrD0o8XNkKDpgm1cDRmuxYEa3j0KfFICMJz7SU6xdjJ97EAgJI/10ETQ
	 NiO9/IIW+pM/I9M+5fVgQmz2GI83+tJQMWYAdA/ew7pBOmXvgxSIUXbE6szruf1EbEEfv
	 Lj1EEnGKgBCbHz1KXN2PqypIqk5SZ0NklpIWLXtmeDP0yYM/tPpAhXMI/U5JJe/Qgmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Jv3ytGk5PrjG0DhoZBlL5F59X6dTntLhsBrKOrNN1yQ=;
	b=o5h/242VLmP7Of2djFLOC/LlWL1u/3jZyyPYYGDbyfZ3l5dd0fOe/F4Y8LoNJhK+a89U
	 iOfghs2kEaJ9OkHgqQPb67UGOnUzpD0/Qs7cqSo4PSSVDzb3eHObuS2XOyu4AcM6lMjMC
	 AnYmxgMSeM3UdwSb/jdBPET65RiN0QEBJM27HZuI6vbEQjY7ZdJ+pndAbFpAROqA+KauZ
	 H6utzZCDRoJ8rs3jYEgURD4RaioZVCaqulGkvPk1UmfJq8ha0lU8EqXVb4IKobsquDfZo
	 jStLccFlkISntJx2n48GpqEJ8YvwIQTZXI9eGoBdtys9gE3sp56G+3XFi/EHDBqk67w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WB97tqcB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6E0606A333
	for <linux-security-module@vger.kernel.org>; Fri,  4 Dec 2026 22:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6E0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WB97tqcB
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71ac9be615eso23206eaf.0
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 14:02:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796421747; cv=none;
        d=google.com; s=arc-20260327;
        b=SaY5604KbAQBEWnqonRu1CP6ooCECFUZgy+uByUkyf9YEWMx5L56sa2Nk3WkTZC9lg
         67rpePoVE3pPIF3LhunKBaOc95G8Se0/BLuoBFlA63yUSXZ6rIGPrJwCr+jUafwjNb/p
         kBNcU8lPkED/bq8qSIWbImAAU5oFZQWwbpt5ChNrKRmsCvBtAY5fGyPGhI7ang5e6hXL
         62hf1mNNX9MbLMU5hxqq+QRZ0zR9IS8RcQWdejjZsxpoK+T25Fy7wnwLcRPw+2hCiOqD
         TSbgHBC/VGXlxqm8ozz/qLcJ1QTpZjcDPnh17/W5R8ohMLQlb3myK+q1QNf+cPwtM1Ac
         +zwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Jv3ytGk5PrjG0DhoZBlL5F59X6dTntLhsBrKOrNN1yQ=;
        fh=DEDBSMhXfrYAeUhyRVmKX1aYZYj8gJx6vsO9TS5ZZFk=;
        b=fFCBQ5IqY5VS6bINMbf2+GHxjcSvK0e2RbntqaNiz28cMrQFoMF9Dd43VyXnTVeRg4
         RJDPA+dTmoPbJQhIk7fJ1Yces0vpDNz6AXvSne2sDyx7/s6/CrYZnhKEORETYuBgvlLN
         B/3XyW0bX68FAarCsE+PlmD9Vrf4JQ4vp5tNPruSaky1X3kWU8xegvHNew2RvXK2P9Lm
         +2F8pxoido0XSuJvy278OnYA/BfeGUxUL3uVX0SM8lILiAPg0V6+amXAZ7jr3HFCA5C0
         7CzQBQVFKACZmPJmM91k0bvNSTpnwnlOc37kF7rTh35pCrCPaRt5NiegZxM/3xtOzuBl
         AF9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1796421747; x=1797026547; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jv3ytGk5PrjG0DhoZBlL5F59X6dTntLhsBrKOrNN1yQ=;
        b=WB97tqcBj8CxMBgyINhOb67owyQ6I7nuPunTZ1tJpondVoo4DgYMMHRmhXBoi5e4+C
         ZSZX9xzEx7ueBqnIfMVRBJIhgy98fy+iNXxRPmSq/4v5XVxaw+ZHkPpbbQxg2+Rd4lAK
         CiaWQaNFzXwazr4EKN5Y3wYywPmLre0nyfGPl+ZaO30e77DICOpN/iMuqhYGufRBaV1j
         j4I2PdM79JKIxWR4HOApWZfcQNvM/ibOsCoJjdOfnukoyOcogap0hVLUUZXeriFnG7sQ
         16w6XB1zmFiL1wcjn5FqfKvM2bu5/Ekx4lH+C8OryHuANIekhy13BWDXBb+Hy3nCRThx
         VuEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796421747; x=1797026547;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jv3ytGk5PrjG0DhoZBlL5F59X6dTntLhsBrKOrNN1yQ=;
        b=RaDFMUx9xJXNhLTUVd0XjTENngFIGwPZRUG6+PEGbkk2zrj0Xj9R6VrpfzBHUKBeud
         QB0KZT/oqL0tJqu4mLmpKCd7pQWT5uPxQcnJqr9uZ2Tf3ayJ/4vVTx57G16IlBjcLJSk
         +G2wQX85K6YnonSNspz4BCZL0z0Fo97BHUXzJ2fSK8uOp8fGvlkL86e/3BI8/u+oxku2
         q8JeDsrCAU4YwPJIwefZnlMpB93vBUfK2lZomChJyIYQ7HZbBCVr+fdXxmaL+U6qajJx
         /JySfxCMIbH/jL9uUM2gY18Td5h999ZjYqWvxsDCeY3tVKW35jNfbMvTEsVbHJREs6Ju
         lQwg==
X-Forwarded-Encrypted: i=1; AL+hErHKHMGRaYO78l0rOV82dqvXZA+jyCrB6z3vPamZYtRtCPdK4k54OxOx968cVd06cSNVTtRpMjCNpiIjXIrueHtfPGjSQOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+Z3rPAFXB3WG1GgfLAEOpqyX5B1QMSxYd/f0UqNjW9NOQ5sQ+
	6+TPYrhDsYiIf7OAjBgbN0C/PdKQoMuUYe2f3G1iUB/2sImpPR0s8s1uuq/ds/vVXVN4IVd/SrI
	bQIzcCHWdKKuf6m2M3ECLuZNWQp//rAOZ1428Pec748eO+mhnMQmBLFdVMI6J1w==
X-Gm-Gg: AZFdTZdYx4+ZZVfQF28blKw3NAO6q/VcWs0wBq5lQwzpHJ/BesQ+zQbKJddDjoJ1Pus
	qJ3ceXoor1Etb6gXTH0aEdkkuznlkNGfztynIe8QvUbS17S7ekO+Bi7elw4N/f8QwKnPZWYEAhq
	TTGYwsJLKyXd0/YWkzY+P/+qwqY4mDP2t5EIqDyE1wUlhTMMQdg+6kLvlm1rXJuV1+QDEsAthQY
	nB6JHAxg5S5h3ZB/oV7+aSVWy5zOKWsa8hsx2+VmT0GZXUtq+6A9Nxc1OCWqE5NuwRt3EXjCsVz
	R3tohcGoQvQ0mtCW0+svAH7uqOzjpl7THIhGZJ8hU0CweeVdmmWlWazur/Rywj+ZLBrNXx53/h0
	9j/4rfyk4996prpWfsX4amcnPC8pA2Sndr60=
X-Received: by 2002:a05:6871:eb18:b0:449:f4c7:c297 with SMTP id
 586e51a60fabf-4e5fbe59145mr1234373fac.3.1796421746584; Fri, 04 Dec 2026
 14:02:26 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-tomoyo-file-getattr-v1-1-b922309ea61f@northecho.dev>
 <CALgo1C9hz-qgT40vU04zDZ+F19wjVFycJqFghpsWLbA=bnQRaQ@mail.gmail.com> <4f0930f3-393e-487b-87b1-338d3a499753@I-love.SAKURA.ne.jp>
In-Reply-To: <4f0930f3-393e-487b-87b1-338d3a499753@I-love.SAKURA.ne.jp>
From: Christopher Lusk <clusk@northecho.dev>
Date: Fri, 4 Dec 2026 17:02:15 -0500
X-Gm-Features: Aa3M54pylatvwF8NtTlil_x-9b23OYWXIVrLoWkUc2HlbU68JPd3xcail42KvYU
Message-ID: <CALgo1C_z2g+TH1g37_g-J8a4=aRzoEJFvE9nLGqRU06P1WNV9g@mail.gmail.com>
Subject: Re: [PATCH -next] tomoyo: check file getattr permission in file_getattr()
To: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Cc: Cai Xinchen <caixinchen1@huawei.com>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Christian Brauner <brauner@kernel.org>, 
	Andrey Albershteyn <aalbersh@redhat.com>, shaos <shawnq1@163.com>, 
	linux-security-module@vger.kernel.org, 
	"miklos@szeredi.hu" <miklos@szeredi.hu>, "amir73il@gmail.com" <amir73il@gmail.com>, linux-unionfs@vger.kernel.org, 
	Kentaro Takeda <takedakn@nttdata.co.jp>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 Tetsuo Handa wrote:
> In TOMOYO, "file getattr" permission is for calling stat().
> TOMOYO does not check attributes that are not in "struct stat".
>
> Therefore, I don't think TOMOYO needs to implement path_file_getattr hook.

Thanks, Tetsuo. Understood, I'm withdrawing this patch. That also
settles the overlayfs copy-up issue from my follow-up.


Thanks,
Christopher
