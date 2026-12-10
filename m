Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796923269;
	b=ohd+Q+DQsaQcgnRiW/4T6yCw7l9duqLMAM95kQ6AumS8h8e4h4hOjyKTt3UJNmucZBpL
	 pm7pQT9y658JmOjFUvdlb/OdlDnPdskzWPPaNoxpsVfCXzKhdSR9fEHqXOhnT2bVKlbAH
	 CXMBiCdRv5PveJW3kdXn9fnnS3ShGeo++pIwLoZ/tcbHRHv+pGU8TSjn3MX9XRvG1r0KG
	 Qm3KRIc+GNKtI0q5atKIGE7a5kfTeycyU67x116vos5Lw0IU3AGTUFkxABuXWnbM7h8W6
	 HN4r5KQ8Or+ZWw1Cawf2XwyTcZUg0cTWoItBbid4nCNitJrOSNX1wZZYGMzxPxAKX/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
	b=TE8mwM2kjwdUEwG5Dd54YNW8+gHSectp+rTKZg8dvWUZDMANzuelnknYzvHJq/PYt9YQ
	 wie49Tab3gbGkAhGAYlWqGrTDDNgcLLLhjHhIhKdBCuk4aNiihZOA5txUx2Wcy14SpW8e
	 RXPyiGw9/TlDR7r2lIqNMN0n3bSs3Kranqa8x9xaHVs+zYCtNKBZsaFFc+k11Et0CQ6dH
	 6U7lIMyjh/aI8dnZTPoXvNCqvLtPh1MnbhDGZjfTx3gcCedM5gY9S8LLYgK9Cq0qc2nsF
	 8xCmJlZ+J0QpheuDv5e6kMIuo9hrFLgb+JfNckDQFkzYMkOZ8R3QiP640gP6NA8ehmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QCQNA0Ac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B18606A325
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 17:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B18606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QCQNA0Ac
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3974c774fso1734858e87.3
        for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 09:21:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796923267; cv=none;
        d=google.com; s=arc-20260327;
        b=lOTCtrMokPALhw1UDtBNtuTtZNCa7rHhQ38t6YLzyrK70ZVaPxlEhcurYq4ugeNDsF
         CmMMkEMRUlAUYtyhMG3ZwP8bJTQofdbknUwCc+hjiu3bNXWtoVV4jaq1hfskJ6UsB0sT
         gLk+pR+Bk2X8tae6qlsTNfYVeART54EMe8iRScsZCB8WMZ6AHFAgSg/W17NZOP9zft57
         VciVbNDo7/m3ZjblPkmhKTc8NeCTWZPp2AoN05RusK1F62c7vevFS7QP9ZqY1Sxlb3K0
         wC5vTB5ZH+q8jdL98hHDucnjvst4b4Qp7+Y5Y/9jn4qqt31Yt9j6ZPyCkw36+y80/DXR
         pxgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
        fh=qrbb+83rjwykz2yBiAe+uA/dXipbDARA0KAPUXiytRg=;
        b=RqS62RgE48uHglInd4RvA973wWLgQ2Q/HFuLua5hGX/b4NHmXebA/TY8YjcQWncK8q
         4Bb5XZhoDxWLppXosb9FcTubHmK/QJJ3IusqVg5OuMY90e5PEfpOZ0WnSQOtTW5ItLld
         4X7v58dU3dRl16uEr5eJrrSvn7mCypbhb5Mum9p0Fx6iNRri61vergvcIpONg+aM+mg9
         b/JEFh75aRZdA+WVTGEo1x2b6J9fer+ysqi21Eq+y4qToNwKzwjn77jL/F1vL3QCPgYb
         3aLZx1mT+MUyPN3pPc8QrSXPeQ/HphOPYCY2qw6f6fY7LU35FqK6Vaq44x9BCnX1fPZG
         4iYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796923267; x=1797528067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
        b=QCQNA0AcVQZR7GCtnz9jug3BHYmaM7advfcc0J4DeTBMOcbXTMdw5gt3mtaX2QuIGQ
         l7zIR4aE+lI97yJo0PXN/lc2GZnBbhwBTop67jGkmZQPur8lTRZO2HtzZ96exd0z4PfB
         s4vTVDpXznelk2/JIom6SmyMLd+8AKaRNlgpLPrKrcQKT6WW3X+O5H10NAMz+0dMkiJu
         994AGlFUR3/KNQ5RFnG3QnkeFZRYf3GxJbJB1vqWrZkexUzAsGFuBHW2MCruDYvV08n2
         HXFb8UvwIIrxVjvIoPk4cKogJvOlHmOrF8/9stqcSvw3RztDfReau6SFH3yV/rcaRDL8
         yjxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923267; x=1797528067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
        b=b3rcg4jtCS24BdmZsNc7Rsp4+1/bdc+OL/9eyxk4RgaZobskwr9JaSmG5Qeduf3Q2u
         gf8uCSXCUQ28sngKtecMzOjKFXvlWmnI4Qn/Knz6KhRIxWXQ6M8MXmhn3tdtnJxLaMgq
         aex/MYy245RoznLNQy1diSgj6t9c4F81PW/pfNTwBgWH/x+fRqKi2VRHj+InMCUrPEiw
         2ffby5eujiuiCzlnCnYAFqNwbpiI53ix4e9eBfAB0V98vKOrT7qvJgn1rIDa96/qacct
         pfCAQre5IBnA6peA0JH6OV4FaCeHrRLxFukjOA3gHvZpk/Nc5i+8za1fnn4/xzGnt7Ep
         6n4Q==
X-Forwarded-Encrypted: i=1; AL+hErHpjlLHeY54Os9Miyvl32nc9z/Jz1octBdRUpYMWMCo4UVvxvl3OTC6+D3DJZ9/mgTMFKsbtHzNVpm2Md5++Qv+KN36GDk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtrfLVimDVJ044XOkA6nZnzCo+392EZErXKbZna1/mwLp+l/Fr
	wOvJxomAiNIg/yZARZWUfGsMmjovfOyj2XJESoe5l3dq5lhz3dcdUh1MU0ppxoBE0uW0FUtGpqP
	/6fQ1V0V2Dh8UZTbeObHHU/PF6c6crzOuv2ZnKFUK
X-Gm-Gg: AZFdTZc2wUikYeV9cdBfcHlzSNQyvMhx/n4JHpxellCxwhE/qxgR0JNHaCEwCiTu5Mw
	3hoRO2QAh00YIx5DSi7NRE9QseOCU2xaVjDoDrLdpYxd2KHQtaEbiOTfOdhsd48Z1sNk9ucsxNK
	FnK8778ixkVohwFJmwAZpPoMpwkiOt1KJ5qcEpme6e5eU0c81peQMICUG9tgNpep2ZxyLLvosBu
	Ehz+HP5kFMjoanBYvZIfs9bc1aWVSeHOj1zdNYYCxwf20QiCWBDOPt1iocDiNq3pkrf6seL6BV8
	slnL6/fughPDMyjFTDcUX8FLA4o70mCvdUKXAbInl2ulcaRkw5xtuC9a21AlT9AOIMAIGmBiEJU
	+yyOFz+wRLAp+cCu65jnExDF9Q3MVCArcag==
X-Received: by 2002:a05:6512:a8e:b0:5c3:a0af:b1cd with SMTP id
 2adb3069b0e04-5c3b4c6c36emr1859540e87.44.1796923266894; Thu, 10 Dec 2026
 09:21:06 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <010201a25f722c90-0c396e17-2e43-48ac-b124-6c640f9a71fc-000000@eu-west-1.amazonses.com>
In-Reply-To: <010201a25f722c90-0c396e17-2e43-48ac-b124-6c640f9a71fc-000000@eu-west-1.amazonses.com>
From: Andy Lutomirski <luto@amacapital.net>
Date: Thu, 10 Dec 2026 09:20:53 -0800
X-Gm-Features: Aa3M54q6kmsOpNy2_lVlo28TQOC2EqZzNql7nP2YJpJyBHcdMhjOpYiEp6QafLg
Message-ID: <CALCETrVFad+fNQ6_tfjdxDU8Un=Xp8YJmi4B0Ut-AqUa7KLa3Q@mail.gmail.com>
Subject: Re: [RFC] Delegating network namespace entry without CAP_SYS_ADMIN
To: Ron Harel <rharel@drivenets.com>
Cc: Christian Brauner <brauner@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Serge Hallyn <serge@hallyn.com>, 
	Niv Bromberg <nbromberg@drivenets.com>, Eyal Kazula <ekazula@drivenets.com>, 
	Gal Raifen <graifen@drivenets.com>, linux-fsdevel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:14=E2=80=AFAM Ron Harel <rharel@drivenets.com> wr=
ote:
>
> Hi,
>
> As part of DriveNets' ongoing security and hardening work, our team has
> been working to reduce the privileges our NOS runs with. One obstacle we
> keep running into is network namespace entry. I'd like to discuss
> allowing an administrator to delegate entry into specific network
> namespaces, without requiring CAP_SYS_ADMIN for it.

What you're describing is an "object capability" (where the object is
the network namespace) along with a capability to do something *to
yourself* that is inherited across execve.  They need separate
treatment.

For the former, I generally find that real capabilities in this sense
map very awkwardly to permission bits on existing objects.  They map
very cleanly to plain OFDs (open file descriptions, aka struct file,
aka what an fd refers to).  You could have an nscapfd that represents
certain capabilities in this style on a network namespace, and you
could easily sidestep all the DAC issues by using SCM_RIGHTS and a
little daemon to manage them.  This is also *far* more flexible than
sticking them in a filesystem will ever be.  If needed, there could be
a new way to stick them in an fs, but I don't think it's worthwhile to
try to make them be the *same inode* as nsfs.

For the latter, you can require either CAP_SYS_ADMIN on current's
userns or new_new_privs.  I think your namespace hierarchy check
proposal is both overcomplicated and probably also unsound.

--Andy
