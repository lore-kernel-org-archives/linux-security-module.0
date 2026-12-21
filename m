Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840347;
	b=a4ialdov7viX3GvrQhfnvd0FW07kn8ckKhENUjtv/tWJvT5ZB0pdBwVbyGb1Gym7OLGQ
	 4higetAfn8VtuiPRbjwWhIOBlaML9smxYXvur4rlseiF1kzXCYzwFSMC/MsGTEY43P/gU
	 JIrhQQymReR5J8Zi6+zNkkA6HRQR9z4WRg43I6a4ad6IO2sIAGJvphbDyKs3pDW3/FAo0
	 Y7TgwR8UEsgP7CMLGUvYb3yHyL2kpM0jaVcxDfiWIENLwWpombO1ZnJx3Bjek+ZlMM2qF
	 AFRMCIJNmrnVvGBVqmZwEt+2WXbm/DRydIRy2UDdmid48GdCwaPOsJTqKk8U2+okslg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840347;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sRv16AVttpTkG4JjlLeWfnF4dpvvMAe3fwO/OCLe3ng=;
	b=3fo8+FNiCeuMwWjmxFJe5pdAVOxa/TNqamTGhssYwDqeuksU8tGJkzGpuHC3B8wOk5du
	 UAeAu/1vc+WIR1RZql7E4W7vqe4LrFLJAqOtae9xZCI/0JNCq257+w6cBaxvj5hYklqIz
	 Fvge4T+AIyxakE4Pkplrn2Vz9iXmquR0zcaNnboNXhHgeaIwT5zcFdPKyN330jZNXRcX2
	 IoLw01ONK4409WtN29upbSh756W2wEzNO3xuNJ0x3JbMMIh2SFDcu+WxSvFaHm4f5RT4e
	 OfSOlVwiP3z7qlPK72YMad6WYy29S52WlN2qBRRF28vwHeK/hhSEOzdQzEJiEzgMFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCLlohJ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F53C606A31A
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 08:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCLlohJ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DDD71F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 08:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840347;
	bh=sRv16AVttpTkG4JjlLeWfnF4dpvvMAe3fwO/OCLe3ng=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=XCLlohJ0E423GhCtu6TmiDeRyKwq9sHZQu3TGLMIHuQ7dzL6CJZO/ZPcWehVLR9HQ
	 sp6Q1KgOVeteGvc46PwxmkdUxb2j8oQvyTyU9JPj8ECZyzEz+DJ2A1utQBONz9GnXT
	 aLXiREJHp/H/unZvyADS/Hj3MoDQz27he02z2fFTEguiY1oq47TVarGUyG7oQ+Eb0j
	 WGge+Sq/3gMUNfRXjcr8bgZE7r2TUTVSVahX0Jbrk522/Ovu0vxvOXHIPCXwGaq6SM
	 Llg+wndyqK3kopgOwFSyaWxP0gVm3EVm9D+8K+TpgrPm4T1OOb34HJf9iGnCnY4ltI
	 xNtkTElW418pw==
Message-ID: <sashiko-outbox-281180@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/17] tpm: Refurbish tpm_transmit_cmd()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221073841.3407880-1-jarkko@kernel.org>
References: <20261221073841.3407880-1-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:05:46 +0000

Sashiko has finished reviewing this 17-patch series:

- Patches 1-16: no issues found.
- Patch 17: skipped (not reviewed).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073841.3407=
880-1-jarkko@kernel.org
