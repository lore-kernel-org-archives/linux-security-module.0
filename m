Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797316062;
	b=TDjkfX9xxqYuiID0JU9vGgKNjub1c+5r6gDwpHIZrfNKHw7uu0yB95iyaOqxBRcWhI+W
	 76xafF65NPreoINnE9f5wjN+nPEeYpSvkznr0irgk1OhQ/szKjSSJW8lxtKb5L5mholW8
	 vSsw7W1R94qT7cpsF/96J7g/uXK91TrPIWxD/xZS0K+21IcDwDewZh2gg5JQvojIwwlGb
	 FTBStKhCVummg/b1i2kHFMTRvhCjQo1hGGLEHjl2GoOemcJyJUfOTp8QfOkONwxC3v5TB
	 YRJJvCQ3s1kmQUk6NmSaxaVCAtIhH51nid/0ffAVrKGouJsgEVIkdgpI90jGTjVtZCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=3prC4Ig9namGhgOiFw4Xp57YVlhRYKauSkJyy6sGJtE=;
	b=AJpPHNsw853I8Lbsi9zb019b6uWS1PYGnmjtsUFnF06YaExbuA6cmFSjCA5+bAsa+PR9
	 a+r6AtNpwnAIe8kXxfGN27mJPG82nVqSmzu2UU9TnCo2Tp2L1ahkTJt+vlfYnA1he+u7Y
	 WfJ+QSXfx3yBuvk7S8hFA4xvkynY8agjR8BNFWv2XGOjFbRsp597xTHrGV1hkLURc/IW9
	 ktfTpKTxnbHDMU4J783J9G4ePnleNizYOdVQBpU0gOhkDxIrhD7yub0jN2+smy/FgiiY1
	 li4FsMCGqbmpMwxu/YaaTbpFRtkiTeL2a6v9FKKVbvcMOYCv/VDvy1oLmpRTxXLCIZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wEq0ns40;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DCBE606A31D
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 06:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DCBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wEq0ns40
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-68095563e82so241882d50.0
        for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 22:27:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797316060; cv=none;
        d=google.com; s=arc-20260327;
        b=fddZTfhHiD9EYblhGIlpp9aUeY19jSxx+mef0VwbYBvH6CQuAUgdqAvxIDuMGbxmbd
         iOZNiJALHexijwtaFBdp3VDUTlT7H9t/7L+9J+AKzqHDw5oZqhrhH3nLDQm/UdkPuf7a
         /AyJ1KM3/rsPwJoVXQYn8KLq01oDt1XQ3HY5DrmkX+sJbAPoI55/rj5sJrKGS9ko//et
         Bnoo+0WM8IvTtuqNCMW92aphT05V6m6/auQQKdSzjDwvsuRXijhbv/P84YxolfRZSxsA
         7ZLJLIOkq93Jq2KeeSSI+5fPpTsGX8UU8RFeQcwfr5qUFSvNS/mnXnOG1Tca6c2bqq1h
         EgiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=3prC4Ig9namGhgOiFw4Xp57YVlhRYKauSkJyy6sGJtE=;
        fh=cei8Ti+luAPxsR7I3PMuaQg0HCAvKyxDcYUirCG2o2A=;
        b=DkpxnI1fTEQ7dcnI3kjZCmA4E41HMr8pYioJ9N4EYCQ0GHn12oinpxlGlTwhAK6mKG
         /prcw7MvgAe7nORt/JV9pkPwnq7d+vCORhncexezQ70G85xJzKZEb5BPqRO7mZmYnA+a
         kr1GFIHGN61pRgkshrzHNMcOEL1+sTCZyX2droBOhDBHUjiRvFk/HhkZqiOYBMx98YMK
         fBrzJoferNZmKY/GH1neLbO7JkjHaWKOTlxJRCBjPx+2RCNpvseHQYS8cE3urjNa6ejj
         OIcO7gSNYqd7T0faM3AvpoSnzc5nY2JZ2lGRfg5fOYMt6L8bVhYnPCiQ/ET1v23v1+rv
         POPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797316060; x=1797920860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3prC4Ig9namGhgOiFw4Xp57YVlhRYKauSkJyy6sGJtE=;
        b=wEq0ns401pNSoUmMVN0cflj81f9i8R/xuNPduBXMOURFZAZSia7YuQKMQlvEIuW9L3
         iIoGepfvTRfWElWxd4ZYGfUt8umKptTGfgOuLgERz2NNJRyiheI1V+8k74bG0qwsOSBv
         OoLI2H6cJzFMwdmyIY80bcTUIKPHzygoUrJ4xQh1qZdn+0Qlu1TOLGxWkEeTV2y39I/x
         XguarXOsPL1Y9+8aEodHy3uYGxRnlF8/xBYDWhMgaz0CTGGfcr/viFW3V+s4YAgRoG5l
         oEzAfy5W+8HFvKGS2W+hsJHrOCCGhroG80zSc+GA99KI1Iied1coZ5drRdfNd87D3LCU
         1PsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797316060; x=1797920860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3prC4Ig9namGhgOiFw4Xp57YVlhRYKauSkJyy6sGJtE=;
        b=Ws87yO87NAmOwjtGqLyBqZCcKw/k0VpBqDbmS2DHvMCWGdiOghB5TUAmH/TQrpjQgt
         FTPH8NhZHgoFVnHkudrdOBM1gKvcuZgYSxVHFJiDd9A0NZIv1L5Tq5jMUUPu983vQbXP
         58CmmOdM5En0RJjc/6MdyLy19wVx+eRVH9TDIAyk3TKTp3cpTOVvG5zVrsCTbWce7PSt
         tlOHWU2gGmPnkS3i2aFPcDOQXcWWFZCP2+Mcec4fLHc13DMatZiuCnLUT7IYtoYmf8lM
         0XSbM7YYZuSCvfTCzXT57KiO6ESgP8Gxm80hjSwDB6B5gsf7XG118dFxEZA8p1PmSYnx
         M2Jg==
X-Forwarded-Encrypted: i=1; AL+hErEswmrXXspZPhmPLH+nOKSJtQkzI5jQo5MoRbvyDxoJ3I96yyXfjPnGUVNKrFKeu6mR2ZG3QMZ92i0stZAvXt0ICVhj2j0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIZt7qntv2OH38rpmSBuREyYrS5cfiVkqaDF+T9nV9eTBU+u3T
	A9wmqxp4ZPkHtJiswZKBubT61vBmR8HzjcD71IdHdoWHBjWudAwaSZwKOgQTyr6Qp+XURantmx7
	emUAqqTKB28f6VzTqvjPGVgp0nAHdGo8=
X-Gm-Gg: AZFdTZdrB+rdGBwBvY6sqpzlIFLsr3hG1EUgr+052ZhXxX5bc+Oz904HJIkEwRFIyCN
	ZaD1pb/zEG/VXLTp++F14pm2NARSsvrsNWoBpeAEkyTh5MkyOaa53Q6FzfjXx+wdYxKkwcQgT0b
	pKFm2pEJ55FCtlQkq9A4cFE76nKDQMIvkTKNQf3iE6Hio0zyS4Xq3zjIHLpY21FMreLUOQBczYH
	TRqYZvB8JmywpcWh8xl4zAQpsXfj+H/RDJa5kYJekrN6jGSt+0pYDxqeYejblquFL4ege5MPSXD
	ygGtp9nWOzRDJZGW42BbgBqvO0Mv4T2hKtqpfNDmZbHF4ol/wj9Pu5neJo5XF210MC+2C6QCYdq
	oyK8gNjdjpQgcfRWLItkXcXwizAc9KomprC1kmWwB4r1IJcrLIj230PO6R5qs57qkP1tBIKXdJ5
	fbNeBKHq0J9i3n3l6sApJDN1vMJg==
X-Received: by 2002:a05:690e:4403:b0:677:cbfc:be28 with SMTP id
 956f58d0204a3-68093c57a17mr275123d50.75.1797316060367; Mon, 14 Dec 2026
 22:27:40 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mallika Suri <mallikasuri10@gmail.com>
Date: Tue, 15 Dec 2026 11:57:26 +0530
X-Gm-Features: Aa3M54pSlgZSGvYNEizNDX8pgMJ4jWhB4YJXpCJnmkqRgXS10XwsUppzxK0zRkI
Message-ID: <CA+1-q-wDDCokh800X=+oELBeWT52D2coNA8M62K25Hi7W=U1Dg@mail.gmail.com>
Subject: Landlock and checkpoint/restore (CRIU)
To: mic@digikod.net
Cc: gnoack@google.com, linux-security-module@vger.kernel.org, 
	areber@redhat.com, Andrei Vagin <avagin@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Resending as plain text, the list rejected the HTML version.
Sorry for the duplicate.

Hi Micka=C3=ABl, G=C3=BCnther,

A process sandboxed with Landlock loses its sandbox after CRIU
checkpoint/restore, silently:
https://github.com/checkpoint-restore/criu/issues/3415

CRIU can't even tell a task is landlocked, so it can't refuse to dump
it. Would you be open to exposing that, say a line in
/proc/<pid>/status or a PIDFD_GET_INFO flag?
Or is there a way I've missed?

Longer term, would reading a domain back (layers, access rights,
rules), maybe behind CAP_CHECKPOINT_RESTORE, ever be acceptable?
I'd be happy to work on either.

Thanks,
Mallika
