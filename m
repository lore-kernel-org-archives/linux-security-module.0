Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837110;
	b=JGtE8g4i79XLLQOynO3pp/WweAc7V9xCHYKtAd/hqmnNrDsd3sOe4Eovw54IIYFQwxRn
	 6ZfjPPt1XnwudLlLSP2Gdn75AOXOIlb9WLxi8ebsAejKrk5GsgfMXXZ+9cO0F+6R1JrFp
	 DCLKzcv4SeyZ9urngfVtSFxS9ua8LZTIaPC8L37CWbwPetZCtibQKM8raBjuSphfT+gKO
	 cn64rehHBvmee12jT41M9ipB72f7H+HxoRy2V68DB3OgG799DF729JkxwEXXsQ2m952ly
	 ss7LnMCopWc9m9wdHWFyF7QkypjlOUjnrRyM6yXKOCCR6wzefjPEiYQsdRADImQjznQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7FGi5D/xtk8lQdFpIRmDdhTWqxqJpX6WvTkJSnwGoyI=;
	b=W5s4dTkCg47SIz3xcWK/GraEhqiFrfrbcpTBmVBh3iuUV+PQewODKDJaRoricL2SPGSJ
	 x3Qz5lEzyJ0pLVtJSWyxMtAmPBThxqLRJXX68ftZTMFK3SwH64RGfKF+q54hFR95o8hUB
	 yjxBE+RRE+0SHlMrgpc68ZdmgDvorcd+Bkwjajb21NfeFrGv6NaMJd+ElMNv4D+G3MtQC
	 BnnkrsAC6HZuzqkUl6rXXsHj+RTZaCvVKrszE3qIqKpucN/ySdIyvyVfIzvdd3OfxdG/p
	 BWon6/CHS+XETzh3XIs0B88kfrsDagWYgUvAJtYCUxn6GxrJBO8KZ8/1nUkw5Z5tFRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MeD63zSr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38BA7606A31A
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 07:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MeD63zSr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025AD1F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 07:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797837110;
	bh=7FGi5D/xtk8lQdFpIRmDdhTWqxqJpX6WvTkJSnwGoyI=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=MeD63zSr9Ld5hRBuLzufI0/8Hnr2VtR7EW7ameVwHwpaySXEfEA5UWxUQP5X0mSIR
	 JIod1Z92hhsAQbKdreuhfT9nxmnDwzC5DCnx1VsyZj9Cyor2OsqSpRfrAWObB3/reE
	 1myF2I2IYqpcTN3Msu2uQVM5XI21LlL0e+hKfmSLWnNVKNEdjFTrDrTcqcYKmfevmg
	 lXOIDB2bKhPwAQ0R5pcbINe+Nn15a9Qhu3U47HjIAAhuopoPf6DONOhAhZMcqqu2y7
	 iBvv2NBAG+fs8eN2KrypZ97hPTa5hRLIO8z/uZC0H1R5C2D0UZtAe+eqE+cwuc2UR7
	 OgUecgxIm4Row==
Message-ID: <sashiko-outbox-281065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/15] tpm: Refurbish tpm_transmit_cmd()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221065150.3010904-1-jarkko@kernel.org>
References: <20261221065150.3010904-1-jarkko@kernel.org>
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
Date: Mon, 21 Dec 2026 07:11:49 +0000

Sashiko has finished reviewing this 15-patch series:

- Patches 1 and 3-14: no issues found.
- Patch 2 ("tpm: Copy only modified data in tpm2_save_space()"): 2
  potential issues (1 Medium, 1 Low)
- Patch 15: skipped (not reviewed).

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221065150.3010=
904-1-jarkko@kernel.org
