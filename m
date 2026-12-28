Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498617;
	b=DMpvqG4I1ZWG1cWDs4l/kUyg38nZ8TZApK3QP9CUPG3cztTfUZszIcc3NsxH+Lxbb1yc
	 0ZXzKbGCoXLRGmsJnbCu5KsqnjiT1F11et+C2uwSvyKjBT79iYZ63o7Ob0FUqTb4K52kq
	 joO6PG3LLf2J4ktXh6ntW4PAit82gzpu3x2i8JS3Rk4NvUDJ81ST/sMUi0LkvEAgJUFvE
	 fQHMhTyY5MTTQpVnio0WWa3HVGhWfCXhfuPkEtrPHwVm4zz8jfUq37st4q9hOR9Lh1XO7
	 9Ou0ay57Pn01Nv2Vi8lMiq/Ym6yVn3DJe818AtE/4ysePb9l16ns0LIqtutbviHBsqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=rZ3qsDhxsB19rKF59RttisFJqZ4RVTflG0OSa2LRxCA=;
	b=osK2qrBd5XY09cyUihm2HBr8Kqx8YUZHrs782hkLqxaPkaAZWOuC2f6ZpJNHpQCpGu3+
	 IMiv6UBIdY39qkeuBV2r+Z5ntWg2h9oxRvC6bSZ3XiI/Oi7UBWrsARXHtstb6kaTl3zP/
	 nu4GHJdcf6UMsu8ao54NjhLHui+4tSsP094zQXipu9L46b44uW7Odqtt5BYYdymEY0fQv
	 9LhEEAiZXVCF8sRNK59I6SbZCCilQ1wnmbVZuuseknSAZixldxfca+zLF55r27b2NjOoE
	 Eu03oqUqrymeDgV2GScT8miermLIjgH59L+VUyHfQ43yDeiS2ozhXwSOOYfuwiOY4CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYmPvZ1n;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6149606A682
	for <linux-security-module@vger.kernel.org>; Mon, 28 Dec 2026 22:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6149606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYmPvZ1n
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f21cc3a4b0so562651e0c.2
        for <linux-security-module@vger.kernel.org>; Mon, 28 Dec 2026 14:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498616; x=1799103416; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rZ3qsDhxsB19rKF59RttisFJqZ4RVTflG0OSa2LRxCA=;
        b=XYmPvZ1nU/q600R+ESgz35baM5dvXYjaSNTVdapC41wL9r0c/pMYscUhnXDZUE5X77
         Y9zmguvv3hREy9pkGBePZlzi/WPaFUxemVWiH1VZU9uUAkNsEjER0QOBxnmHGvYbRAqZ
         0cI0E4Je/hbh+FgsPFxcs5UmrSX7fpMFlhHf12r1qQ6gQRd+vd2aiudjFPC3AlgcR65c
         zZgg67ERZuPPhL3qpdkKGU5x1qrCzmqsq9o1XmtWPXEj+R2C5NQru8hTAhJV1EngGf5T
         zxA/nYRi0wbdz37qveGs//1kq54Wug6ZIQ11X/j3iL09KwRKP9CXjd0hQR+U57wjHHJ0
         desQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498616; x=1799103416;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rZ3qsDhxsB19rKF59RttisFJqZ4RVTflG0OSa2LRxCA=;
        b=LqjTfuucex5Tk7hV9DKp+9QFzPp4C9TO0Ghpon8oKAVXVLtVl3tDJ0T6xtkZuImhkG
         pphprWv1mVGGJD58UQ2fEehULnZqQLrBBaL4ku6jdlzpIH0wX5Vw/wn7JVKdkxe0jEF6
         TmSJt+7HaTOzmEArOmiVq2dtAlEdEOy+rDYrChOU7l8UfbrruEQxEbhmMqw+9x0oIoj6
         4AFlpu2a124dwg8IW6x89QppX0IF1NMhlU6tFqX2a3/Hm8nwSlB+wFKc4I7S8eRWYKDe
         u2KRr16YwkbWnMdYldrNsfnZ2QQh+3Ky05gYb3fUUMYUXwf6eUW203l9qXrFcNV1oLFZ
         1rbg==
X-Forwarded-Encrypted: i=1; AL+hErG7MoHpRfB1dpHT4xvLjxhKQseZ6IFgMcNrnBgKuw+YWAmjDMTquIsFtoyYqID5ShmMb3zbkPtGemqxPpgmHsbqXqDeFMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCroEmmtE6WKkgqLFMQjc7rE8UGRuHSvWuBsSJpuC6Fr6oVq8w
	L/KcQQP88UM2E62miedfRIOQRIpcPxLo6Ne+FXuqtip6hrSdlSRuckt+
X-Gm-Gg: AZFdTZdiiMt9elkr7Hp+X4EWwnxiF7tH/pLr7Get/DwaiGbDqDEvc1tkav0o4sqjx2T
	7mY4tOVJ7+xYuKqnqmWmc7Lkx/iSp33StRJhaS2yEiv06cj+VT3WaozERQxa2G/WRItSOAxXFqu
	ALlNOcXdjEp5MDtZv0wAcwZ+LxPulEHywYs/FTtq3DAPP2XbZoSqD1mvrPFT8belSEgu1V6qGo3
	gopB2NS0P2VQL4CmGawqgCvAsbTk1ciDMPbGsdKR7n5fEhq2zYtDnlmTjOnOa53YgEaCZTwPwpo
	JLr8rUo5vEehwWIFZi8R4aKM4wpl7hPpz4GmySShyfzDqg2IlX7KLQR4CofMAAeBpNw+uUG216c
	YtG2Ynhqy/GMles6znLZYgoJ6391UBcA1LfXjB8GO7hp2auBsMAAdIwFrPUFhDVoDvfUSsAiotS
	8+J+9UTyN5jDPWUnk6vTjrYakTkltiiizLXVdOBw1G5Uwe6asHK8PJCRygOEdLGMXe1OQwhDPm0
	TgSf0D/Li9ZM8Z4eEbAYfcT+os/6nvTFZsjyVGnzeEqUMAXTNDJhZYS3lnr4DS+awJSAz2u+h5E
	YtFQ/ZfRxFMbrUafrjuz6wA1TaFQFvEv4qHr04wsNlgtV5oAJ8O/O6tdN3t9qSJKnLTQyBu0f8h
	UssgcQXSGIRMLND0rIATwqyzcX5SeECISDJYr/+kPj8F7x56S+2xQZcO2xdY6RBn+i/p+Xw8nBg
	==
X-Received: by 2002:a05:6122:e225:b0:5f0:42e1:d0b3 with SMTP id 71dfb90a1353d-5f1f4b88ad3mr5645189e0c.11.1798498615695;
        Mon, 28 Dec 2026 14:56:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f20cbb2595sm3457408e0c.3.2026.12.28.14.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:56:54 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 14:56:50 -0800
Message-Id: <DNWQJRNPT0CT.2QEBDYQEBAQBV@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Henry Qiu" <linux@cbcicada.com>, <linux-integrity@vger.kernel.org>
Cc: "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto Sassu"
 <roberto.sassu@huawei.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>,
 "Eric Snowberg" <eric.snowberg@oracle.com>, "Paul Moore"
 <paul@paul-moore.com>, "James Morris" <jmorris@namei.org>, "Serge E.
 Hallyn" <serge@hallyn.com>, <linux-kernel@vger.kernel.org>,
 <linux-security-module@vger.kernel.org>, <bpf@vger.kernel.org>
Subject: Re: [RFC PATCH] ima: measure BPF program load attempts as critical
 data
In-Reply-To: <20261228084816.60894-1-linux@cbcicada.com>
References: <20261228084816.60894-1-linux@cbcicada.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 28, 2026 at 12:48 AM Henry Qiu <linux@cbcicada.com> wrote:
> bpf_prog_calc_tag() already clears map FDs when computing the program
> tag. IMA applies the same principle when measuring instructions: it
> hashes a copy with direct map FDs set to zero. For BTF references, zero

Nack.
LSMs should not parse bpf insns or keep their own copy of
bpf_prog_calc_tag(). That's a layering violation.

> When the hook runs, IMA records the event as "bpf_load" if the policy
> selects it for measurement. Since BPF events are critical data, the rule
> "measure func=CRITICAL_DATA" covers them, as does the
> ima_policy=critical_data boot option. To select only BPF events, use

sashiko is right about the cost.
It hits hosts that didn't ask to measure bpf.

With ima_policy=critical_data a container with a bpf token can now
OOM the host. Every load with a new prog name adds a record, even when
the verifier rejects the prog. IMA keeps the record and doesn't charge
it to memcg.

With ima_policy=tcb IMA copies and hashes the insns on every load.
Then it finds no rule for bpf and drops the digest.

> To generate a reference value for the insn_digest field shown above, use
> the instruction array the loader is about to submit via the bpf()
> syscall with the BPF_PROG_LOAD command, after any relocations.

This digest doesn't identify the prog.
libbpf patches CO-RE offsets and kfunc ids into the insns,
so the same prog has a different digest on another kernel.

Different progs can have the same digest too.
Take an unsigned xdp prog and add one BPF_CORE_TYPE_ID_LOCAL relo:

  bpf_check()
    security_bpf_prog_load()   r0 = XDP_DROP; exit   <- IMA hashes this
    bpf_check_core_relo()      r0 = XDP_PASS; exit   <- this runs

libbpf loads progs that share a subprog as entries.
Every entry gets a record with the digest of one insn:

  bpf_prog_alloc_entries()
    eattr.insn_cnt = 1;
    entry = bpf_prog_alloc_attr(&eattr, uattr);
    security_bpf_prog_load(entry, ...);      <- entry->len == 1

> A future BPF change could expose their digest so that measurements could
> distinguish programs with identical instructions but different signed
> map data.

No need. A light skeleton embeds the loader insns, the map data and
the signature in the binary.
IMA can measure that binary and the signing keys today:

  measure func=BPRM_CHECK
  measure func=KEY_CHECK keyrings=.bpf

Use these rules instead, and let bpf-lsm reject unsigned loads.
See Documentation/bpf/signing.rst.

pw-bot: cr
