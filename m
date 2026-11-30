Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043401;
	b=FviMgfUgqTL/o7Vbpv+6wcuWansR/lK/Ic2B+7wMX0DN7RwjwP1q1IqRic5SCn3a4emh
	 UMqc8Gnf9GTihnNNtT4k1kuAGPopD39zIfxyZUo3C6+JlooyYHUFKFYeK7RG9UyKkejvQ
	 5SGOLV36PWqZplWYwzz4wyPjP2x7rw+Ebfc8kMiRuVR/j1fwWEYfYRq+fibzt0N+sGcRV
	 BWiDsgrTekU0c5UgFFU5DZLb5E5yBc/XkXL7m/wfBqYYCNyiANn/pI5OOMoxMq+o8XOFw
	 6zaIc9qNNZ7h9kBliHo+CjY+MCrf0rG7TB2A1kbLL3FMw3zy5wwBcfn/vNaZ90yk3dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J8Y7dF7CU+Md0iwchOU8iZZ8YOPt8mgWc97wQzSr2iY=;
	b=4YKaSKZE0VOWs1h5hi6yNWusLd20ZX2oWpGWjf+lfqlae00tMY7I+LWpY2vVl5XEb72N
	 xDSA+YsrceQ52mquMsT96nlnfMs2opOjN8VRlUIUEOUVqv5l1+/2mC2WDA21yWhhCs27v
	 JjkrRJyqzHtM0CsmYU0fauWdATIVRqL09vh6FPuJrVk5fgpuEDX/24EjVDz2nxAo+RUSN
	 ORbzAQKhPzYL0VRjkCXCXjId1QakEkFRfggM3ErhMAluCGDJLngloqOaYRGQgiH69fSTU
	 T3mu0sXtp3HB7OCztOIShvRXVIut1hUWXfNxLamQ1+c+HRvrnNKWhW+5VxADR/UtNew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=IKBEf880;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799A3606A329
	for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 12:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799A3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=IKBEf880
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6450341f8f.0
        for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 04:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796043399; x=1796648199; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J8Y7dF7CU+Md0iwchOU8iZZ8YOPt8mgWc97wQzSr2iY=;
        b=IKBEf880I7BUZxkDlzLi6e1JwN1V8sugVUJT8A2P7bNRuyWxVuuicdMcEMFw/6qRfF
         vCYdiRGDuFDLK4m7rSWJ99WsgsJcf2jEP/IQYeHqTNaiv3EgOcwmHtYrHH4wxgm7Xb0E
         MXePbXXXr1OXiKJH3J44aB5fTEh8D0q4Z5vi9gEQb+cwmDaqH8v2CJDszhBX8jwDlWz+
         a1atZGfe9w5v+b5+81VN1mnyfCefI18rpGdxH8mTvXLpI8phCtza6/wlnPUl8zmxdXcf
         29HyAGmYF9P+Cw+NovCf9S56/sJycz897STQGcbc5whnGoOrJhPpWsI42+REH8u6Tsvk
         NxCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043399; x=1796648199;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8Y7dF7CU+Md0iwchOU8iZZ8YOPt8mgWc97wQzSr2iY=;
        b=F3ac0kpfAsjCPIromzEUL8Ytvdxj9TJus3/fg7h9/tjKq8bBk2OQTTC6XfU7ZFAF1f
         uJ3HchSmL/Hbz9Gatrqo2TsSaSgLeEZLFpBVhWLV8I7IzrzjTeaZWnuD95mrV+6Tz7WL
         EcCoPPAVj8O6m40RQqrsNKw3GibMHKtfpwxzuWWmU+Fk3m4QldoT8Tsmm+Q/l+nOttyd
         NKjCNPOI98aLHfKXza8V4mbKnXP3Y9LB0L16808WKX0g0agV1wZ845tBKEyFvR/2TAyH
         B/Ly+kp6x7PntNTORyi68sT2a3wBdjUhNoLIZAdekQVVInEvRb/AsQhgM0Ae8Et78i8f
         bc1w==
X-Forwarded-Encrypted: i=1; AL+hErHOV45G8GAObWicZLf7XeQHO3pQoY7jrm939InBL+TaH7CXCxf9VYHjEjwFKlC1iFdFLmDL0wf9k0y5GTDMVTsTanGuB80=@vger.kernel.org
X-Gm-Message-State: APuU4Z95hYQAYVA8uaOJVsny+e69KcsOREftmc9gqfXBjH1rH/PnDdT3
	7omKDcJhE3fSB2rAvYgYT2FvKzZvmpyNfi178rmj20Rar1ki7u9+U+DceDsNaFS2Dds=
X-Gm-Gg: AZFdTZc7kiuggWKyUEdEbr9/XH+Z5koH7RVK34ZpG7sxcU7Qx5Lgv0XutPyVjHHmm+m
	y1lijXvvp6DB74/wfM3MIrQCrDUve4x1Vd378WquG1bTcd04M+HXBTrxQ3QLS7ZJ7AA0IIo5dyx
	d+cNlGK4yCqRLfbpJPONUAQ2ZVQL11qzXYCy/WEiWdAtO5FeKyqodjNU/g1GUIqAS4Fkbq6O5g4
	XyTm6NF7ycmSbNCTJ0tfM9mOXLL1/Bl/TpOvEHAoQEzTqOSWFHdxWyNpH61+2k3NR2FjO+wxkvH
	IBBvalk7fDA+eS0MnBBPiGbPaFX3FS1FQFBEUivzqKPeVLwvWHnoxUsPOofowo8qCrGKMGwvlKN
	vLeGQicge2bCbrGBCucDP8aRFZIbU1NUyFm6Cz7+oSUy04X2E0zVNXgpMazl21eXAAn73gcIEaX
	eAsvi1qljRWQryicJSD9y3hyre1ZN43zunCYeF8phfxo0aor4//celIFmp0fei+F/L8RYvu8z5A
	9MbH3l0WgWkKsMNOwFpbu6xh7ccCzsBrUxuxFEisYMA6pqeDhaJNun6zXD5F5IsXJeTTv2H3Rl9
	FvCNcTDxZoMq+O9vdhF1GTz3bI1EfriRIAQsx16K
X-Received: by 2002:adf:f192:0:b0:491:e477:6820 with SMTP id ffacd0b85a97d-4abb3a4d388mr49508853f8f.20.1796043398552;
        Mon, 30 Nov 2026 04:56:38 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989eesm64145566f8f.50.2026.11.30.04.56.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:38 -0800 (PST)
Date: Mon, 30 Nov 2026 13:56:33 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Suzuki Poulose <suzuki.poulose@arm.com>, Steven Price <steven.price@arm.com>, 
	Sami Mujawar <sami.mujawar@arm.com>, thuth@redhat.com, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>, Pawel Chmielewski <pawel.chmielewski@intel.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, Len Brown <lenb@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v3 7/8] attestation: providers: introduce CCA Guest
 attestation provider
Message-ID: <aw1vgdl1YYpVHana@FV6GYCPJ69>
References: <20261127-arm_cca_mr-v3-0-df3230afce8f@arm.com>
 <20261127-arm_cca_mr-v3-7-df3230afce8f@arm.com>
 <20261127170722.GT246011@ziepe.ca>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127170722.GT246011@ziepe.ca>

Fri, Nov 27, 2026 at 06:07:22PM +0100, jgg@ziepe.ca wrote:
>On Fri, Nov 27, 2026 at 03:33:02PM +0000, Yeoreum Yun wrote:
>> Introduce CCA Realm Guest attestation provider for retrieving:
>> 
>>   - RIM, REM0-REM3 measurement registers.
>>   - CCA attestation token
>>   - CCEL event log
>> 
>> used for CCA Realm Guest attestation.
>
>This is great to see positive proof that the API fits CCA!
>
>> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
>> ---
>>  drivers/attestation/Kconfig               |  10 +
>>  drivers/attestation/Makefile              |   5 +
>>  drivers/attestation/providers/cca_guest.c | 582 ++++++++++++++++++++++++++++++
>>  3 files changed, 597 insertions(+)
>
>But we need to do alot more work on this to make the drivers slimmer.
>
>First, we need to pull drivers/virt/coco/arm-cca-guest/main.c which is
>the evidence part of this driver into drivers/attestation and build
>the MR stuff on top of that.
>
>Second, things like CCEL need to be handled by core code. The driver
>should only indicate it "claims" the CCEL if the core code happens to
>find one. TDX and ARM shouldn't have any direct CCEL stuff beyond
>that.
>
>Similarly the TCG log should work the same way.
>
>I'm also wondering if too much code is leaking into to drivers to
>implement the uAPI. We should take a look at this vs the TDX one and
>make sure we have the right level of helpers and abstraction.
>
>I also can't help but notice there isn't a single comment in any of
>this, it should be a bit more descriptive why some of these things are
>in here.
>
>> +static enum hash_algo cca_guest_attestation_algorithms[] = {
>> +	HASH_ALGO_SHA512,
>> +};
>
>static const
>
>> +
>> +static const struct attestation_mr_props cca_guest_attestation_mrs[] = {
>> +	{
>> +		.id = 0,
>> +		.name = "rim",
>> +		.algorithms = cca_guest_attestation_algorithms,
>> +		.algorithms_count = ARRAY_SIZE(cca_guest_attestation_algorithms),
>> +	},
>> +	{
>> +		.id = 1,
>> +		.name = "rem0",
>> +		.algorithms = cca_guest_attestation_algorithms,
>> +		.algorithms_count = ARRAY_SIZE(cca_guest_attestation_algorithms),
>> +		.has_register_index = true,
>> +		.register_index = 0,
>> +		.extendable = true,
>> +	},
>> +	{
>> +		.id = 2,
>> +		.name = "rem1",
>> +		.algorithms = cca_guest_attestation_algorithms,
>> +		.algorithms_count = ARRAY_SIZE(cca_guest_attestation_algorithms),
>> +		.has_register_index = true,
>> +		.register_index = 1,
>> +		.extendable = true,
>> +	},
>> +	{
>> +		.id = 3,
>> +		.name = "rem2",
>> +		.algorithms = cca_guest_attestation_algorithms,
>> +		.algorithms_count = ARRAY_SIZE(cca_guest_attestation_algorithms),
>> +		.has_register_index = true,
>> +		.register_index = 2,
>> +		.extendable = true,
>> +	},
>> +	{
>> +		.id = 4,
>> +		.name = "rem3",
>> +		.algorithms = cca_guest_attestation_algorithms,
>> +		.algorithms_count = ARRAY_SIZE(cca_guest_attestation_algorithms),
>> +		.has_register_index = true,
>> +		.register_index = 3,
>> +		.extendable = true,
>> +	},
>> +};
>
>Jiri this probably isn't going to scale when we get to 32 PCRs on a
>TPM.

Perhaps we can have some groups, like:

static const struct attestation_mr_props cca_guest_attestation_mrs[] = {
	{
		.first_id = 0,
		.mrs_count = 1,
		.name = "rim",
		.algorithms = cca_guest_attestation_algorithms,
		.algorithms_count =
			ARRAY_SIZE(cca_guest_attestation_algorithms),
	},
	{
		.first_id = 1,
		.mrs_count = 4,
		.name = "rem%u",
		.algorithms = cca_guest_attestation_algorithms,
		.algorithms_count =
			ARRAY_SIZE(cca_guest_attestation_algorithms),
		.has_register_index = true,
		.first_register_index = 0,
		.extendable = true,
	},
};

?

>
>> +
>> +static const struct attestation_evidence_format cca_attestation_token_formats[] = {
>> +	{ .vendor = true, .value = CTLV_ATTESTATION_CCA_GUEST_EVIDENCE_VENDOR_FORMAT_CCA_ATTESTATION_TOKEN },
>> +};
>
>should be the generic EAT token type
>
>> +
>> +static const struct attestation_evidence_format cca_guest_attestation_log_formats[] = {
>> +	{ .value = CTLV_ATTESTATION_EVIDENCE_FORMAT_CCEL },
>> +};
>> +
>> +static const struct attestation_evidence_challenge_length
>> +cca_guest_attestation_challenge_lengths[] = {
>> +	{ .min = RSI_ATTEST_CHALLENGE_MIN_SIZE, .max = RSI_ATTEST_CHALLENGE_MAX_SIZE },
>> +};
>> +
>> +static struct attestation_evidence_supported_object
>> +cca_guest_attestation_evidence_objects[] = {
>> +	{
>> +		.evidence_class = ATTESTATION_EVIDENCE_SIGNED,
>> +		.formats = cca_attestation_token_formats,
>> +		.formats_count = ARRAY_SIZE(cca_attestation_token_formats),
>> +		.challenge_lengths = cca_guest_attestation_challenge_lengths,
>> +		.challenge_lengths_count =
>> +			ARRAY_SIZE(cca_guest_attestation_challenge_lengths),
>> +		.max_length = 0,
>> +		.binds_mrs = true,
>> +	},
>> +#ifdef CONFIG_ACPI
>> +	{
>> +		.evidence_class = ATTESTATION_EVIDENCE_EVENT_LOG,
>> +		.formats = cca_guest_attestation_log_formats,
>> +		.formats_count = ARRAY_SIZE(cca_guest_attestation_log_formats),
>> +		.max_length = 0,
>> +	},
>> +#endif
>
>Jiri, same scaling issue, CCEL should be handled by core code so it
>needs to be inserted dynamically into the evidence list.

Yeah, I was thingking about it. We can build the evidence-object list
during initialization, rather than treating the provider's array as the
final list.

Also. I think each object should have own callback.


>
>> +static long cca_guest_get_max_token_size(void)
>> +{
>> +	u8 dummy[RSI_ATTEST_CHALLENGE_MAX_SIZE] = { 0x00, };
>> +
>> +	return rsi_attestation_token_init(dummy, RSI_ATTEST_CHALLENGE_MAX_SIZE);
>> +}
>> +
>> +static int cca_guest_get_attest_tokens(const struct cca_guest_attestation *cca_guest_att,
>> +				       const void *challenge, size_t challenge_size,
>> +				       u8 *token, size_t *token_size)
>> +{
>> +	int ret;
>> +	long max_token_size;
>> +	void *buf;
>> +	unsigned long granule, offset, len, rsi_ret;
>> +
>> +	guard(migrate)();
>> +
>> +	max_token_size = rsi_attestation_token_init(challenge, challenge_size);
>> +	if (max_token_size <= 0)
>> +		return -EINVAL;
>> +
>> +	if (max_token_size != cca_guest_att->max_token_size)
>> +		return -ESTALE;
>
>What is this and the related work? That isn't making sense to
>me. If the token size is not absolutely fixed when the driver starts
>then it should be fully dynamic and this just streams the variable
>sized token.
>
>Ideally directly into user memory so we don't need to allocate a kvmalloc.
>
>> +static int
>> +cca_guest_attestation_evidence_get(struct attestation_dev *att,
>> +				   const struct attestation_evidence_request *request,
>> +				   struct attestation_evidence_result *result)
>> +{
>> +	struct cca_guest_attestation *cca_guest_att = to_cca_guest_attestation(att);
>> +	size_t i, length;
>> +	void *buffer;
>> +	int ret = 0, ccel_obj_idx;
>> +
>> +	ccel_obj_idx = cca_guest_att->ccel_obj_idx;
>> +
>> +	for (i = 0; !ret && i < request->objects_count; i++) {
>> +		const struct attestation_evidence_object_request *object =
>> +			&request->objects[i];
>> +		struct attestation_evidence_object_result *produced =
>> +			&result->objects[i];
>
>I feel like the core code should be doing more of this for the
>drivers... Drivers should have an op to return a single evidence, for
>an ID that they control. ie the core code should be returning the CCEL
>for its id, and when we get to SPDM other common code will handle ids
>too.
>
>Maybe the evidence itself needs an ops?

Okay, makes sense the core may help a bit more. Perhaps just a simple
change of evidence_get (or per object callback) being called per-object
and core doing the iteration?


>
>> +static const struct arm_smccc_device_id cca_guest_attest_id_table[] = {
>> +	{ .func_id = SMC_RSI_ABI_VERSION, },
>> +	{ },
>> +};
>> +MODULE_DEVICE_TABLE(arm_smccc, cca_guest_attest_id_table);
>
>This isn't OK.. We only get one struct device per RSI and it gets to
>bind to only one driver. Given there are other drivers that will need
>to use the RSI, like the TSM and others, this needs some other
>solution?
>
>Jason
