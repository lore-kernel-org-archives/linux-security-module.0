Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502428;
	b=wzC1GsttD1IKRhh9WktFgCgl2Kp1eP1XpjIZXqV3gcKY67TeWn79auAKl6TXipBuaGP2
	 HwYv7H13WbbeJRyGAZNhQhfZX09HPIFkmtH/4hrEKy3HpiruaYr4cH4/gLoEtWcJ8evO9
	 /rR++ZjPO521tsWmAo7h6aAloegPhp2795/4UX5YXTQOC6JXwxOS3uhAOOXBLWfiHTv/c
	 X6rHvv5934gRYgIzPQyEh5+vFqXCeGc5Vh0hq55Da3VW2oTjJ91C8dq1ze5aMWu1O7tk2
	 8KZicV3Fcy7v4HWtbBtEYoq0p4b8exPV6GPQxTjD/NezeaJixEI+sMLGSzvqEa1HrTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5MaNspv+8NqiIshr/1RFI8os31lNyBjxiwFhvxccPX8=;
	b=i+PwPpB3BMabvi7oRincYy5PhOGR4Ks1UawKJ+cNab/Xgf+JOHSfiHWRs4DJYUWKXgc9
	 eFYEG2/BH3JHKFduAJ52GZ+V/crpyR6lAGl21kVp9kJctOXKa1vQtt7QUbrsf//E92I5y
	 6r2Q83AB6S5xKWwJ5ox0lxHXY5zM3oFroZh1jq/MhYs6kahMSNUsvMYo1pDQ6Lf12oMA1
	 5EKpbcW190kstfh5KUFWhgRtfiFmH2oznhaCAtfqVEft++w7VpJYWwQ1+GpLs/uhGUbDP
	 G3JDXkjPlxht3bXvIxg9+/CMkHup3wcZHQpoKZrciMr0cDQqOqu4hkKF4kwKtvV3hyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZqOb/7d/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7390C606A688
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 10:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqOb/7d/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 201BD1F01569
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 10:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502428;
	bh=5MaNspv+8NqiIshr/1RFI8os31lNyBjxiwFhvxccPX8=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=ZqOb/7d/U7CWEK7AwLEUzbMxnVxPzw5CQW+N6ZJsKpYJD01+FX56t/F85khvJGJOV
	 U8bWuOhRaroboS/FL/mP0tOosRI3IPUseYocBARCmBPlFL6PYJqK8Q0DOilYVBxn8y
	 U6KI/Lre4qonu/gb5PfIbzhghEoRuc1kPyVNud6y6/S5IfKkFxCB0YaN9AQbd6Vmxc
	 8tO+7s3n+pPLQTzKf46i0s3OmOLYcvDhPBt4T5hkM0n71ZqOoPT0KFIESNfNPcAt3A
	 4DeiDvrEgxppmDBEGTAKQljwtwSNFdHQBPTNQn1N4QPVf6RVvOnsA4BpI2ePad2Cvj
	 mxTIXs61UDG7w==
Message-ID: <sashiko-outbox-274964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] landlock: Document that FD_CLOEXEC is set on new
 rulesets
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-landlock-cloexec-docs-v1-1-42ede0cb3e32@gmail.com>
References: <20261217-landlock-cloexec-docs-v1-1-42ede0cb3e32@gmail.com>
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
Date: Thu, 17 Dec 2026 10:13:47 +0000

> Various users already rely on this (e.g., the Go standard library in
> the upcoming Go 1.28), but the documentation forgot to mention it.
>=20
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-landlock-c=
loexec-docs-v1-1-42ede0cb3e32@gmail.com?part=3D1
