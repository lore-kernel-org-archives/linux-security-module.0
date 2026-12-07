Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796602174;
	b=RBvPqr4UE5/8l6bcy1iwiBlhbDg49nQBx0aVLlvoDZXFILc4sI99hlrxBnseMUL22Vx2
	 7+s5+sviPZ9Lvpmfm1+ehRml9pwNWZrS+13ldlezHgy4oJM6U0tknuI3m3sj/3qou29H6
	 UMHpd01eiR8NBI4gVAnoWkLKGCsUahA41Lw7dpQrsdDqbwxKbxOcMO1L5AW8ybCagrs4O
	 ad5tTjaQdmF7BQirKjS4XaMe81uDJE3TCDDWcOE+fTRz7hrVXAYfrlbaxIjE2+7LXDm35
	 8Ah0u1YjLVXAS/MPROSTjweJy2qVJknq2+fqjx45Tp68PvYQpmTFqsg0bMipasl469g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796602174;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t6UvGCN9TQ1eWtplF518/WazlzzhFQYNruL7UdNVCZU=;
	b=Lp3XMC9fdoHEbeiNzf0iiD/1YSMwRxAfQtyURZ+X0epv+AI/yXtBlPyYlSdHwIaIckea
	 wTkHJ3g/RkWCtIZVtYS5cOmcn66mkzrpnoMi7ANhnM8GVpX3h+AE6H0wZFbfYUwHdLf3w
	 66od5/iUYDjwdSBTPZCMpgbDFqrpdoaTOdWZvhyaf88Ab/r9ZMA0SOLxHbuO6pEcCaloG
	 yySN2WKw6KskKDjywhLlWtKD3toWqjmsepjDiPcDbWHxEbVGhxI+k3BhDMdoRsMkhiLWs
	 YrhcjhA3UaAxUj2d+YNCCzmjSZhRCeptK7HCBQMyaJVS7hxGj4Fq1v90H72BtBxCzTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRBXyfgD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6DB606A31F;
	Mon,  7 Dec 2026 00:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRBXyfgD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905EF1F0093B;
	Mon,  7 Dec 2026 00:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796602173;
	bh=t6UvGCN9TQ1eWtplF518/WazlzzhFQYNruL7UdNVCZU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lRBXyfgDSgpCqGofNpHEV+sodZtE5JqGraUpq9J9yixYbi/m+y9Yjf0r3Taw5AZuA
	 UOmwbYg2RxCBwIZmxKKKfufXu2rs+1NXIJNrG0mJI/gNs8AgpNYpKag/QiZs1q/29n
	 7tJRXW6y3XvWJK1LGHUxJmrriT14OBXT61ASh+y+KZ6Z3JR6rKo2I0sif4GTvEL89e
	 SWWh80Hh9ik4RUqq/lkzWF1yj6Mv1QRp5tY2DhZpRneOdS/D+t4JHL3A5fpGcwlR+4
	 fICsAVNLmtI5gKJIXTfV5YKlatDwWaqsi5pNp4iNxoy/6X/yB2qdvokCIzeYc0/uZO
	 EUX97ipEGNzTg==
Date: Mon, 7 Dec 2026 01:09:30 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
Subject: Re: [PATCH 1/4] landlock: don't sleep uninterruptibly in the TSYNC
 task work
Message-ID: <20261207-denkspiel-soeben-titan-5dda40e9cc37@brauner>
References: <20261206-work-landlock-tsync-v1-0-c735a72bbf27@kernel.org>
 <20261206-geimpft-bildschirm-hirse-11bc8481615a@brauner>
 <sashiko-outbox-253006@kernel.org>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-253006@kernel.org>

On Sun, Dec 06, 2026 at 11:14:25PM +0000, sashiko-bot@kernel.org wrote:
> Can aborting here without setting ctx->preparation_error break TSYNC
> atomicity when a fatal signal races with complete_all()?

SIGKILL is group-wide so nobody returns to userspace here.
