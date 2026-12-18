Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558704;
	b=aKwQqNYeiqmWIbKVCedqb21s2Q5BpAB4oWU5HY/pzYthvjyv1tNW6lkpWg2mxBx6XctQ
	 8qIttscSlEjoZJ6Y77mhJpV2SUMPjOaY7D9OKAYCxeMd2592oxkwcqSr8/PYyxB19FGzw
	 L/ZAbbnnlT1BPfLFfnG4jlQ8cHZVDRB3aQbXbQGyRlDqt+70WvEVuXyRpdVvScptVKuGB
	 dK9AlWdyYtajRZMHxfFVPJsKbuIaoGGcaurcEcuW+mPGsD/lv/zc9GJXmLWBMitclbS/G
	 Xys11/GM07IY43S+MYfncXv+4JNScoxGoo2YviiHnJ47Bbre8cvcHv3jVquliT51voQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558704;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aFD91psdHxF0ajdenyePsWSumBKcPIxfQc1JLBkuI+k=;
	b=notSTqEqRCR2Kp3cnZLiaTQGM818wiD7a7b+X/mTaUZWvlY7Ofwcr/Cm8UhmJWPteGjx
	 /KmYYNEj4iDozqbpeCkjHObsEyoElUntXfcUDB7ObY6FiiVJIT/HTuJ9cAlFO89GexnYN
	 B1vBQV7EZeASf4skGSy1O6hCpNIOOiqCACQzb5R0mubI1Uzn9h9TrSoUulINyWilQge1H
	 er4RcLdR987TmcuKqukbjPWfVxCM/vNYleyQwGyJIaeHY8/usETnkatZq6ZTr1h4oKSOw
	 V9xvRvkmKYct2Q/HSdnaUGHrT/c212Z8t7TveVf979//mS6YX/R2Bqh3Y1RGq/5l2Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRZWDElx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC39606A31D;
	Fri, 18 Dec 2026 01:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRZWDElx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF86A1F000D9;
	Fri, 18 Dec 2026 01:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797558704;
	bh=aFD91psdHxF0ajdenyePsWSumBKcPIxfQc1JLBkuI+k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CRZWDElxYKfS/ib30ZPGiDg+F0093V/AxW/twU5RnqLM918dAJ01TRiDT9ALttA6A
	 OFVPxRppC466qB76sDlinFf04v3yqA4eFJ4EgKJvqQB0ciuXxMa7LIxDRypdcOQD3V
	 hRR77hP29hLkjfZ5uGuxbZXT6vWOBM+r2Aiw7vD1/mDFEeMh8e1HnQk6LgaxPPCwO2
	 hEGTq+l4spm2rfVxZ0mn3GMYFnTsI46TYy2u+tM2egzH9zw2OOsqDQTHMlRsIcLOPM
	 phcm6PkUqY+KJJtCSmRKkWu/IEYzPm7d2dS2g4B9QxAGRnxkYouiEvx2yQqzmtTt3A
	 WC/Q0hfyXzcGQ==
Date: Thu, 17 Dec 2026 17:51:43 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Linkui Xiao <xiaolinkui@126.com>
Cc: Paul Moore <paul@paul-moore.com>, netdev@vger.kernel.org, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, James Morris
 <jmorris@namei.org>, linux-security-module@vger.kernel.org,
 linux-kernel@vger.kernel.org, Linkui Xiao <xiaolinkui@kylinos.cn>
Subject: Re: [PATCH net] netlabel: fix a race in
 netlbl_unlhsh_condremove_iface()
Message-ID: <20261217175143.0156c38a@kernel.org>
In-Reply-To: <20261127092325.3563681-1-xiaolinkui@126.com>
References: <20261127092325.3563681-1-xiaolinkui@126.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 27 Nov 2026 17:23:24 +0800 Linkui Xiao wrote:
> Subject: [PATCH net] netlabel: fix a race in netlbl_unlhsh_condremove_iface()

Applied both patches from this thread, thanks!
