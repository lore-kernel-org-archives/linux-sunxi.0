Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498776;
	b=f2DAnZHcbqdbPEJZXZA56RLs8KXl5LegG5CFdb8f+4QEdywiysQ29A/SicC7VMuLydvr
	 w0xO2eOBJzZietG7UNPkWfGLi4ikStuDWlzr9ZP6j8PPWIwIXVDgVOJ7Gvmb4+vuVYce4
	 uh1oDv5b6iGqK1UNOQ0PQnSfXvIqZGVM+N+Y0ib70wDu6jRo3tEvy1gP4UrHetwY/IIf0
	 bnbt/1X4dg2yC34M+kQHx5cf6W5vW07p5GtxQ+faddWPVzrY5O+o+3wraBamlUqYEDBEg
	 B+FmmQgLEsLtZfi5KtR+h8OoFh/OUL/Aw+5HUbRGQy6+17WOx5Hh/BE3Cqi4UIum2yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jd1UrwQojBo8yAwtRkBjd/lN1Jjx8WTCtomx7/pPBPs=;
	b=M+Luc/7SLP1A8DVRWuTaDRsJytHCGcN4NUxkp3i8G7z+dqdj8tcdEhU/yIUyQqRRcRLt
	 qEvWn5I7L/jRIqqLDFTNmFNyTbWhQyE3gF/hFyJkFl8X3r2HBsgZgnOOx9gGyVAFejEQL
	 e9Ja2I1T0M9wVszj1M80rCwJZChXLSWP7MNpNQsjchC5pGQatv5nUUFjsS30Q+gIx/WK/
	 wYVBCXYNszhr1XeXlZUcyhc1J9ItON5Ykixrr29f5L25gFrE0jmdMvb5tqEAlscllT8vz
	 kJOHuxBkeTjPOUNt9b58BHIsR62tfEJFPjTMgdVNtQrBG4dWIpNw1GnvLl0PU8Wbe/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3pQ2WSf;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A55606A329
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 09:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A55606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3pQ2WSf
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f05bc71e01so3155755ad.0
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 01:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498775; x=1798103575; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jd1UrwQojBo8yAwtRkBjd/lN1Jjx8WTCtomx7/pPBPs=;
        b=R3pQ2WSfx/yglW3VsUPpDb3enFjryAEXKd80cQi7ZMd3a8cN/edpzukJigFvUnGcLS
         ui2V7yWYMp2TXAStquTyQFLM2Ic8e9kCeJJ4UUwFnK7DPVA5cVgajFmY9cRmWj7cizy0
         JwN8yBZaFlqHUM849B9iZa89pHTn9gdmdzBGSVheX/JjCvLEkpc8TBfbsh8OuUL2n9+2
         444+2rq1JjeU/+mA0sGguTfN1578sZ/oGaMyw6fmcyxewKnEgbbArCujnmW8dscJiblT
         yM5Jg5uRzrhkB5D87QgZBYLKokNhZYXC5/M+CeDF7y4hUi5YokbSpvRjaNTeiWA4OA5J
         Jp+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498775; x=1798103575;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jd1UrwQojBo8yAwtRkBjd/lN1Jjx8WTCtomx7/pPBPs=;
        b=TjbPWffTlXzPK4xQl5Rt7b+POAh7xy1O932weMW3E38gAgkoHxzydBVXC9lzye8QBz
         p3DE+5lCb9gDIu0TE21WHTdXYrzHHQnombzBpHCXSGeaC85qFOPiEjaF+lsrs8lYJrIg
         RFuQi3WX5Ix97zdS23skRzUFswenhDavFfc0MKVPmTVRysypAMC/0FuYJqzCVK+U4Ky9
         5QLdxQTXYnhd6CGkw08ITXZJGD7qXFe4wGB+1CkyxQ55YjSeC+celqthbj+yz3uMHi9+
         Yi8l1vFEd19kYYX7Ljo52HpU+8O3tru90gNpOKxf1zkPCAkfhCS7dekS9vXuaMYq5XpX
         KNag==
X-Forwarded-Encrypted: i=1; AL+hErGKb1+WAMUjlb19/35DbJgxaG38cpYmt5j6K9+Lnz6XxCsCNCXRF1WgaoXlofL1GqxWgqEISWnfVLvS7w==@lists.linux.dev
X-Gm-Message-State: AB4q+uH4Xw0GzoXVJTW3uBNVgkUO7Nsxe7OunmoGJ6fiOjaejoQuqS/t
	J20oato6Ri2TfOglyisa4XhzdMTSc2K+XrmPHDTigRKbQliTQ5bXOSFu
X-Gm-Gg: AZFdTZfvjMAW0Fy6ZWoHUO2vW8tZ51qbKKcusr1z/Cy6hLK9TGGSSMULAAbqupAJxva
	96OCqY0JeYJ5lAjFkK5E2wgUOe5GQNWO+rthjlANxG8NFK0t55TQ3IKC+CocvBYAKhvQt9F+vW4
	7Kck+ixuk37MXz4uR3n2NoMH2drRF3Y1+4BAO/yTYbpY3m3Jv61a7PgsXY2mSXiZjm11RlU/kBd
	qRBoKPbclRSYIq7pDNf95caqy3tJq/I2YKMQoEYQyZFaA5kh76C1xsRWjkZOPlLA69NHkGAuNYS
	W2homhGneL7nwLP3mTTTnnY9PrJoHyCSAIVv2eWi7whld3ki1qH6R98eLQ2MlJfpUgOkHE8UCGg
	f9quhWOS1Sgwbxj8t6GMFvvTyTza1RgGux0An65N+s3LlH6TAGMIkBT7pTTy2oT5Rlszm9k7eHT
	hE3spGPOhsJcjb2JbDtHK6us4JCyD8Iey74romuZN8ut3HddqOtxySb3uvlfdzKnF8xAXulYcJd
	wrZKp5Z+SVfWT25ppntVCu4r+dOTANzUZID+AHxaXynKuzGtxLL4EjftMXUKHfTUnRHqKDWEKkB
	RhQAWeVWHmMckrOBJ+DWRQMx+ppBoSGcKhRAqZy77jKhwEWM0Y9mk+UIegMhy2TwX/qY/qA5PPj
	jFrWJv1WVV1w2Wnm8faStSQ6mKAiLDKkCFEJ2EH7bmEk=
X-Received: by 2002:a17:90a:e7cc:b0:3b3:cb3b:1965 with SMTP id 98e67ed59e1d1-3b9701f85fbmr861994a91.16.1797498775343;
        Thu, 17 Dec 2026 01:12:55 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d79cdsm15203840a91.4.2026.12.17.01.12.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:12:54 -0800 (PST)
Message-ID: <5bca3fb8-d1da-44d5-a895-fa9fc2660cc9@gmail.com>
Date: Thu, 17 Dec 2026 16:12:50 +0700
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] crypto: sun8i-ce - enable hmac(sha256) on H6/H616
To: sashiko-reviews@lists.linux.dev,
 Corentin Labbe <clabbe.montjoie@gmail.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-sunxi@lists.linux.dev
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216-hmac-v1-4-c8228105579b@gmail.com>
 <sashiko-outbox-272922@kernel.org>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <sashiko-outbox-272922@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/12/2569 BE 18:47, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] crypto: sun8i-ce: hmac(sha256) priority 300 shadows SIMD
>   hmac-sha256-lib
> - [Low] crypto: sun8i-ce: commit message compares HMAC-SHA256 to itself
> - [Low] crypto: sun8i-ce: missing HMAC_SHA256 case in
>   sun8i_ce_hash_prepare()
> - [Low] crypto: sun8i-ce: unzeroed HMAC key on DMA error in
>   sun8i_ce_hash_prepare()
> --
> 
> commit 463861702cec7e7fd1e0b851062a952ff53f44f6
> Author: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
> 
> crypto: sun8i-ce - enable hmac(sha256) on H6/H616
> 
> This commit enables hardware-accelerated hmac(sha256) support for the
> Allwinner H6 and H616 Crypto Engine variants.
> 
>> The H6/H616 CE computes HMAC-SHA256 using the same hardware pipeline as
>> HMAC-SHA256.
> 
> [Severity: Low]
> This sentence compares HMAC-SHA256 to itself; should the second
> occurrence be HMAC-SHA1?

> 
>> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
>> index 41d58982e03f2..380a6a2deb344 100644
>> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
>> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
> 
> [ ... ]
> 
>> @@ -638,6 +638,39 @@ static struct sun8i_ce_alg_template ce_algs[] = {
>>  		.do_one_request = sun8i_ce_hash_run,
>>  	},
>>  },
>> +{	.type = CRYPTO_ALG_TYPE_AHASH,
>> +	.ce_algo_id = CE_ID_HASH_HMAC_SHA256,
>> +	.alg.hash.base = {
>> +		.init = sun8i_ce_hash_init,
>> +		.update = sun8i_ce_hash_update,
>> +		.final = sun8i_ce_hash_final,
>> +		.finup = sun8i_ce_hash_finup,
>> +		.digest = sun8i_ce_hash_digest,
>> +		.export = sun8i_ce_hash_export,
>> +		.import = sun8i_ce_hash_import,
>> +		.init_tfm = sun8i_ce_hash_init_tfm,
>> +		.exit_tfm = sun8i_ce_hash_exit_tfm,
>> +		.setkey = sun8i_ce_hmac_setkey,
>> +		.halg = {
>> +			.digestsize = SHA256_DIGEST_SIZE,
>> +			.statesize = sizeof(struct sha256_state),
>> +			.base = {
>> +				.cra_name = "hmac(sha256)",
>> +				.cra_driver_name = "hmac-sha256-sun8i-ce",
>> +				.cra_priority = 300,
> 
> [Severity: Medium]
> Does setting cra_priority to 300 shadow the arch-accelerated
> hmac-sha256-lib implementation from crypto/sha256.c?
> 
> Because CONFIG_CRYPTO_DEV_SUN8I_CE_HASH selects CRYPTO_SHA256,
> hmac-sha256-lib (also priority 300) registers first.
> __crypto_register_alg() prepends newer entries and __crypto_alg_lookup()
> requires a strictly higher priority, so hmac-sha256-sun8i-ce wins the tie.
> 

Yes, /proc/crypto reports that both hmac-sha256-lib and hmac-sha256-sun8i-ce 
have the same priority (300), and since hmac-sha256-sun8i-ce register later
it would shadow hmac-sha256-lib for ahash callers. I tested it by running
tcrypt (mode=400 alg="hmac(sha256)" klen=64). The result showed that sun8i-ce 
was selected.

Given that benchmark results showing hmac-sha256-sun8i-ce is slower than
hmac-sha256-lib, I plan to drop this.

Just curious, do the algorithm already supports by sun8i-ce (such as md5, sha1, 
sha256, etc) face the same priority shadowing issue against the *-lib 
implementations? If so, would it make sense to look to adjust its cra_priority 
in a separate patch?
> On H6/H616 this demotes ahash hmac(sha256) callers such as IPsec from
> inline ARM64 SIMD.  Incremental callers fall back to hmac-sha256-lib
> while paying a full memset() per init and holding CE runtime PM active,
> and digest() calls incur kthread wakeup, ce->mlock, DMA mapping, and IRQ.
> 
> [ ... ]
> 
>> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
>> index c438cdb6af71b..b8311f24744bc 100644
>> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
>> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> 
> [ ... ]
> 
>> @@ -76,7 +77,8 @@
>>  #define CE_ID_HASH_SHA384	4
>>  #define CE_ID_HASH_SHA512	5
>>  #define CE_ID_HASH_HMAC_SHA1	6
>> -#define CE_ID_HASH_MAX		7
>> +#define CE_ID_HASH_HMAC_SHA256	7
>> +#define CE_ID_HASH_MAX		8
> 
> [Severity: Low]
> Should CE_ID_HASH_HMAC_SHA256 also be handled in the software-padding
> switch in sun8i_ce_hash_prepare()?
> 
> drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c:sun8i_ce_hash_prepare() {
> 	...
> 		case CE_ID_HASH_SHA256:
> 		case CE_ID_HASH_HMAC_SHA1:
> 			j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
> 			break;
> 	...
> }
> 
> Current H6 and H616 variants set hash_hardware_padding, so this path is
> not hit today, but sun8i_ce_register_algs() only rejects software-padded
> HMAC on ESR_H6.  Any other variant without hardware padding enabling
> CE_ALG_HMAC_SHA256 would leave j at 0 and fail every request with -EINVAL.
> 
> [ ... ]
> 
>> @@ -384,6 +386,7 @@ static inline bool sun8i_ce_hash_is_hmac(u32 ce_algo_id)
>>  {
>>  	switch (ce_algo_id) {
>>  	case CE_ID_HASH_HMAC_SHA1:
>> +	case CE_ID_HASH_HMAC_SHA256:
>>  		return true;
>>  	default:
>>  		return false;
> 
> [Severity: Low]
> Can sun8i_ce_hash_prepare() leave HMAC key material unzeroed in rctx on
> DMA mapping failure?
> 
> When sun8i_ce_hash_is_hmac() is true, sun8i_ce_hash_prepare() copies
> tfmctx->ipad and tfmctx->key into rctx before dma_map_single().  If
> mapping ipad fails it jumps to err_unmap_result, skipping memzero_explicit()
> on both; if mapping key fails it jumps to err_unmap_ipad, skipping key.
>

I think it is the same as https://sashiko.dev/#/patchset/20261216-hmac-v1-0-c8228105579b@gmail.com?part=3.

> Callers such as algif_hash free the request via sock_kfree_s() without
> zeroing it, leaving up to 64 bytes of copied key material in freed slab
> memory.  Zeroing rctx->key and rctx->ipad unconditionally on the error
> path would close this gap.
> 

