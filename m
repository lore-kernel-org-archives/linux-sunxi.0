Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496227;
	b=Uc/Qzi5NTcMufhQUBwJI+KoH1seIlUk/JUXPGibLE+g7/LpwG62GDVlci2sgsQKLbghB
	 Wzz7sqZxki2Me39mOuyh4QPgSgR0wSmTv84n382CYCXreHsWqn4/ui4ficQ/ppBR29gS+
	 B9L4sUikAh4XRdBV3KQkSRdRFSO/qyTAG9sdnJ5w/RhrP7JZrlJS8nlT0sje1J7LgVIMc
	 LhhRbJFcAF64vnxMvSRNLqqwz+ZGNM2fNygucO+8hslnvD+ylNVqlyT0JJLWA2ImWOUv+
	 yIdFsnrGAIDwS11TxbsTOmDu3dp7VSUQcv4pmgZ0At7WH65ESxgbJoeBhqJa8gD61LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SrU7ZLGL+E2k7KfK284sO623QYE8gt4Pwk78DHtMLoE=;
	b=tunUyRsTYr5bVs7SmiAWqQN+tecy6biFloHzlDvNFujZDxGVMAgROUCzHYcq09hs5qG0
	 +zsAQvW/WQF0L8wF4WJAQvrhnHkj6LyYRy7dM3Dm1yj+5yZR1gItyjLDZfaMV3vRWS0Ri
	 hKs7uGoNUZgnxJiQbrx843bluooyJjjobM4Ge0VJhWNp/S7HLGiCSJ3DXtYkIH0eulM/P
	 YVroacaMppECc0moymWxOQdReJBY/lc6dytoJNwsB69f2cwxdIuV5xv06s90ghXWDhGR0
	 7+dPcCHkHhB3s+I01F6v9M3rTijxg6pgB/3e0wbOBxShpD4rA/Gje2Iz6HqqKJZ31GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+vFyqXc;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0E5606A329
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 08:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0E5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+vFyqXc
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3f51d444aso149981a12.0
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 00:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496227; x=1798101027; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SrU7ZLGL+E2k7KfK284sO623QYE8gt4Pwk78DHtMLoE=;
        b=U+vFyqXcYnBJeEBbTBDFpSHXQwxhASrsl9E9PW1f9n5tM7hQytRF/LEqQ4sIxddd1U
         OmtrLyOJSZRuPAZUKdcvh7rd3tea2/BbGLEdTfNuFrsbibllcPyy5QgY/co1nOvjlCRt
         mhazPHh6CptBaeGzqMjRsnqGTpSQvlHTPAMRoEkTLBiDETifzi/klTALg5ZWMMX6CRFS
         nWZOZw5qXSdqwjKzGQL4J+q9xgIt3vHUNBlnFHvYZvlDyCXduR52jiREHaMYOCqWmDTC
         MREXQszRfpNFiWO0XpuocToWT6+wYa3eN1d7tOpKGS3xYy9DNvgkXsT8h+Lp/jXXkCGt
         Wu+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496227; x=1798101027;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SrU7ZLGL+E2k7KfK284sO623QYE8gt4Pwk78DHtMLoE=;
        b=1Qy09YCiXmbA9JuagNnISmnZExujmJN/MLodR8T2o9s2NFdzAJmklrOmxAf41AyF21
         pD8jeLVY3HPNawlU3Y7R/GYtyG0RiGBBjXux/789R+MaVFBJtEOLwv5+Hy/jxvOZ/n7i
         dVrpCu08cbcndxdXQ5+xcDToEYOGINe3lmy5syyY/FLT5TbariW+JzROy0Hq3ktd5p5L
         XWApn79/iUDXxnekVZk6jqrCQZHg/YRJIedQUE4NtXJVmrvFXSy6ZNbVf+Zl9vTw632z
         ZcEODRKW33moj1kgCwiuVpZlB8PViP5Qi1eD0Pwbiq4l9xSBUXmZnp6+nASCls+w1moc
         TOHA==
X-Forwarded-Encrypted: i=1; AL+hErHzbfFtAZaAtDPfyqhkgnV2kw9LH/+L+YB9vpFZv0SAjOJQUYHdk66HGp6IqzF8PyRAFq63JJpAkDtpxg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE2Hi+XY3UFvDqEwD1Rn/saEoBcPeSO03s78Lk9SBvroZIUnt7O
	mFpEK/n3ZMxQ8NPCnrNKBVkJd0SLkNoXnqGudgK9B07rb5LsSMgOxc3Q
X-Gm-Gg: AZFdTZfexDMF/euw6Oiv0wH/m+Y8kGwm9mzccjvwIR3Kng2/R67Mk9cn+OonNYHkadr
	F5voR6NHEZV8qPGAsn+xk0UeGHt96oH/DTZsP34kVhc3J0RxoJSRqIyGG7gApRDJT3E8xdio6nC
	9kMaL8rXG8kAOdX0dcX+ff6JFqCyRCO9B/xlx8uK7E/HyOZ+CunSmBU5vLJdud6BAH+fIub8DSe
	zD7mi7ohgAXK7OoGv3k2XlP8O03creE15GOT7hcHwzn1QghoC1fTkdpAym9wrvlzmKBY2+vVYhg
	p4jPaSHoNmc/U3vPNJMMDtfkdhX+7zw2vENEoSXaNAX3CVjxF4O/dwm5V5TPKR1zVFQg7SqnrlC
	l++Tcu15VButtjqu1E9UEi4/zojE6TqvLWghvLUaMkI3M8y5Sh8lKDPnkH9Qq2uEwvFB5QUTMla
	wCt7lp+5mzTQmJWfNO2bfFoty81OYP86m/EnkouVn8Xr3VEdy4O4QTz3TNL2fvUOcRwCXzIWW4v
	h8jqPeP+f1BYGgcty8hacBVpzipZfYg/NY7iJLN6iNKCGNdi8Vub2V+ijssPIW8zee3uLwI5dp/
	CiWQKhDjzWpSTwiBB9UYzh+C8KIsMoapiOVBkeuHcnXxXo6zlq6wOXfrU/JTNdP0OenzayD+KZw
	u0+/+041pN/3Br2clCOwVxJUW0WZsD91xFoFH+04EWvk=
X-Received: by 2002:a05:6a20:c914:b0:3de:71c4:a22b with SMTP id adf61e73a8af0-429e5fd5972mr981222637.1.1797496226714;
        Thu, 17 Dec 2026 00:30:26 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d5786dsm3974407a12.6.2026.12.17.00.30.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:30:26 -0800 (PST)
Message-ID: <dcb33d4f-b541-46a6-887d-a12c0fd89ec2@gmail.com>
Date: Thu, 17 Dec 2026 15:30:21 +0700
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
Subject: Re: [PATCH 3/4] crypto: sun8i-ce - enable hmac(sha1) on H6/H616
To: sashiko-reviews@lists.linux.dev,
 Corentin Labbe <clabbe.montjoie@gmail.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-sunxi@lists.linux.dev
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216-hmac-v1-3-c8228105579b@gmail.com>
 <sashiko-outbox-272921@kernel.org>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <sashiko-outbox-272921@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/12/2569 BE 18:47, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] crypto: sun8i-ce: uncleared HMAC key on DMA error in
>   sun8i_ce_hash_prepare()
> --
> 
> commit 462249e006569ecb47b915c67c434a9063694f60
> Author: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
> 
> crypto: sun8i-ce - enable hmac(sha1) on H6/H616
> 
> This commit adds hardware-accelerated hmac(sha1) support for the Allwinner
> H6 and H616 Crypto Engine, passing the inner padded key in the first SG
> entry and the block-sized key via t_ctr.
> 
>> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
>> index e7f8cbbd6d867..af14445410880 100644
>> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
>> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
> 
> [ ... ]
> 
>> @@ -403,6 +438,34 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
>>  	byte_count = areq->nbytes;
>>  	j = 0;
>>  
>> +	if (hmac) {
>> +		memcpy(rctx->ipad, tfmctx->ipad, bs);
>> +		memcpy(rctx->key, tfmctx->key, bs);
>> +
>> +		rctx->ipad_len = bs;
>> +		rctx->addr_ipad = dma_map_single(ce->dev, rctx->ipad, rctx->ipad_len,
>> +						DMA_TO_DEVICE);
>> +		cet->t_src[0].addr = desc_addr_val_le32(ce, rctx->addr_ipad);
>> +		cet->t_src[0].len = cpu_to_le32(rctx->ipad_len / 4);
>> +		if (dma_mapping_error(ce->dev, rctx->addr_ipad)) {
>> +			dev_err(ce->dev, "DMA error on ipad\n");
>> +			err = -EINVAL;
>> +			goto err_unmap_result;
>> +		}
>> +
>> +		byte_count += rctx->ipad_len;
>> +
>> +		rctx->key_len = bs;
>> +		rctx->addr_key = dma_map_single(ce->dev, rctx->key, rctx->key_len,
>> +						DMA_TO_DEVICE);
>> +		cet->t_ctr = desc_addr_val_le32(ce, rctx->addr_key);
>> +		if (dma_mapping_error(ce->dev, rctx->addr_key)) {
>> +			dev_err(ce->dev, "DMA error on key\n");
>> +			err = -EINVAL;
>> +			goto err_unmap_ipad;
>> +		}
>> +	}
> 
> [ ... ]
> 
>> +err_unmap_key:
>> +	if (hmac) {
>> +		dma_unmap_single(ce->dev, rctx->addr_key, rctx->key_len,
>> +			DMA_TO_DEVICE);
>> +		memzero_explicit(rctx->key, rctx->key_len);
>> +	}
>> +
>> +err_unmap_ipad:
>> +	if (hmac) {
>> +		dma_unmap_single(ce->dev, rctx->addr_ipad, rctx->ipad_len,
>> +			DMA_TO_DEVICE);
>> +		memzero_explicit(rctx->ipad, rctx->ipad_len);
>> +	}
>> +
>>  err_unmap_result:
> 
> [Severity: Low]
> Can rctx->ipad or rctx->key be left uncleared on a DMA mapping error?
> 
> Both buffers are copied from tfmctx before either is mapped.  If
> dma_map_single() fails for rctx->ipad, the jump to err_unmap_result
> skips memzero_explicit() on both buffers; if it fails for rctx->key,
> err_unmap_ipad leaves rctx->key uncleared.
> 
> Since sun8i_ce_hash_run() returns immediately on prepare errors and
> ahash_request_free() frees the request with kfree(), the key material
> remains in the freed buffer.  Moving the memzero_explicit() calls to
> err_unmap_result would cover both error paths.
> 
I think moving the memzero_explicit() calls to err_unmap_result make sense.
It still needs to check hmac flag.
