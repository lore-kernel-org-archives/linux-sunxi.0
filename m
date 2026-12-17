Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500722;
	b=DMSEYpUgRcCyT4ALt4BpFnCQrxfIsSirWG/FusUnR7n2UgQl+pbSGEPOtSX1FEqIFuVu
	 afYEtyPmiA+A3GfVHcUZZTE1WKB0MHg2LhHYZc7rcRE7yBCyb2FijmpHOi8mD/xlkgAvP
	 7V8/dNlXv2R+T8Ha+NECxhUTSMN7uSHUGBl7ANNZrMyfh463JGZeUgSGmlHTfQPAPEF/W
	 jd3QGGb2rgPB4s+9DNkSVeAXyFLz2mqpc3/7uB9a4yN4xgU0wu3S5lfM8YjszWq7aDivW
	 UwOeKgLUKeqwauie7JH5oiGWolbyxFDDFMYaNQLB7wVi3vDa8f+RcZZ9Ux3ddTaPeoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=diCSJLjckNQr7kuJJiBZf8Y+OBlv5Eu1GSxOejORq0U=;
	b=aw2fPyLeIS2FbktJ/tPj+fhNO4xBAUjhLiIA3KNYuINXk3jp/WNk2Tru2Yj+LRccJA9s
	 xOReq77Tj1C/5JjclWnNAHeOLMOVBtEWMrPJGx2KqZlo/Lbxjp2KfzDi/S89RyMf1+80A
	 4awXyiLQRpMXaI3a8APU6Py26bm90D+4ZX8Z5GuWoVJJWZh2h1zJLzLL9My4pQVQ08tFM
	 GiqQpg0a84RJnZcZxs2YPVxpSnSZ25jPYIGy3y+XtQLeVxNri+lqRISEpgYlx2yDQiIBI
	 PvDdxbSZJDhWibWG7Womkoonw8Cwzk9WrtzrRr1uUFCcoPnygsf3MNdQ7u493W7K9Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ucIX/h3D";
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E66606A32F
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 09:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E66606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucIX/h3D
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so347802a91.1
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 01:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500721; x=1798105521; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=diCSJLjckNQr7kuJJiBZf8Y+OBlv5Eu1GSxOejORq0U=;
        b=ucIX/h3D2lHOS4ab5n13mF23iY8rJ3O7TaYlAhew0bPbZROPWeWe0sltsfVPrQ3LRC
         qHUhjH4FyVB+kUgFmO5ikYHdkAC3U8OsTS6u2bDmgMd35f4UuNPTuaD6g3wlLDC8Li0l
         t0Ex2VvDbtIfDJQ3DQAFnlU5IYV318q7/rwGEvN0VP4ukEiVMK5eCK7/dKQ7Zx/uip2k
         zMyn9xPoqr8q12/tRK012mAN6P8/r2P+/h/el9cCnCZyqAh7eOGi/aJrW4ZfxD/fO1mS
         CIatLkxWg7qK0WBo2p5YcauLmSRHhk1lBF81ETlDrjATIKOjzutG9UDOEfZitAIPAFDU
         B+KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500721; x=1798105521;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=diCSJLjckNQr7kuJJiBZf8Y+OBlv5Eu1GSxOejORq0U=;
        b=KKGeYn/PXN/3EFiwVLnroNkqOn5t6eJqy8GZoIus3BMclmGrpsR89/dQV2o3LaBUcC
         YNtsWRVykRVmwpzcyVtlbFU5s1v72gQIYOM6dPeWAlFj7llpIOnNtSs8d5I0PNJNZul8
         K9rvBpcLfFjG2s3ydYOC0v7mPesugo6V44qw0ibNobQFzG6WwOq8bB1r5vtnt7cRUEN3
         23Tzq7dhDd3qicvmedataHumDU/tWyaejPEMyT+bZCbq+4mrNf6ej5/tFvh5IGRSjpyv
         wwCKpxk3cvkntvx2qoCuomJ8BaOCy+uGKEqx90xuZ4vrQcl9U8avDNFs8Y0Ht1Wv0dWt
         YQaw==
X-Forwarded-Encrypted: i=1; AL+hErFnX3DBnaNDuLviJadd7Ym/KSBzvtjrr/T1miTNCPkco5acdRpGLYjpkR/U+6b9F1JM3Pmn1Zhv4EB3XA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG/Fscruj8jbziyxXRD05EtIcMsTyEcBbrRYzY+CSrNWoxmCQSY
	sOTaKVqPuvVcBNfxJVufvX6GcJ+agosyCixXwOz7dGHChAqtFzUfmwZ9
X-Gm-Gg: AZFdTZfilQXkLNdqJfz+1Gqiehn/+2xvXvw4g6dMQnD5qn6kp3QAb6evw6VXA+VgZHt
	SOnwH3tzlS6eu6AD4hnNDl/mFX7TYsurevh2N1UqYuwvw9N63PeXEFEb+lJwI/t5Kef++XMbHQN
	+6ED8vHuAjCjxfrqzUUdXrQ3rX9ojEA02/VYfZ+f/NIxqRvAAEEl0ynnnfhmHWn2EV+5Z6BEQtW
	0rT9aUFbCX1XFW7Tw2EJtfXI6wRdxlrTyNtIwujqCX9N8HUMASqhrS+XikqCJVIj9iRf3N7jTBp
	9X9/mjsKjSf5zG0tDY/8y2/luWLDSvNE5KQbv5G0XWQnn/DpQmG49BXSfgVxc9nzuY1Vx8+FEH8
	6r3eFu4B7WwTOyvfwHPcFPNZNNAxgIptS49zTiTIxoP8CTBM+HNPH2lSykMxMzOQGJSrD5+Tj/T
	AL9j4/6Om8yFXt+fDl85XpBUutW7LXruHbQwS1qOUJdi1Poxs7RnL4SMUeYynqjdeaYw4Ep43z3
	NAHlj9jGWlfY2O0ldsBDg2CZYiUZqbyJJ8h9LXMG13oJvMgIi0+5kh7PGRICwvXXkESkEAQb02f
	a4GKhCDrV9yXq6QLD4nRWRfl7JIJjEA0W6SdRTz+HwmcUoa8elKXn9k+/njgu+ku5TPw9Zg6aT5
	Rdgiz8dsy6yGEysvYbLxHPX29Y/3t7NkPVpECSHrm4GCPDQ==
X-Received: by 2002:a17:90b:4a87:b0:3b9:5105:634c with SMTP id 98e67ed59e1d1-3b970179edbmr699396a91.28.1797500721371;
        Thu, 17 Dec 2026 01:45:21 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm15499506a91.13.2026.12.17.01.45.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:45:20 -0800 (PST)
Message-ID: <f625f0f1-2d3c-4340-b4e4-4ca9dbefe860@gmail.com>
Date: Thu, 17 Dec 2026 16:45:15 +0700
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
Subject: Re: [PATCH 0/4] crypto: sun8i-ce - add hmac(sha1) and hmac(sha256)
 support on H6/H616
To: Eric Biggers <ebiggers@kernel.org>
Cc: Corentin Labbe <clabbe.montjoie@gmail.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, linux-crypto@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216195526.GD2008@quark>
 <d0a18e6a-f10a-442b-bf4f-fafd40d7e146@gmail.com>
 <20261217090627.GA166480@sol>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <20261217090627.GA166480@sol>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17/12/2569 BE 16:06, Eric Biggers wrote:
> On Thu, Dec 17, 2026 at 03:15:25PM +0700, Woradorn Laodhanadhaworn wrote:
>> On 17/12/2569 BE 02:55, Eric Biggers wrote:
>>> On Wed, Dec 16, 2026 at 06:34:24PM +0700, Woradorn Laodhanadhaworn wrote:
>>>> This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
>>>> Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.
>>>
>>> Has this been tested with any specific kernel feature, with benchmark
>>> results showing that it actually improves performance over the existing
>>> optimized CPU-based code?  In almost every case this style of offload
>>> driver has actually turned out to be slower, sometimes by a lot.
>>>
>>> Also note that SHA-1 is very outdated and rarely used anymore.
>>>
>>> - Eric
>>
>> Thank you for the review and feedback.
>>
>> I ran tcrypt (mode=400, klen=20/64/80) on H618 to compare 
>> hmac-sha1-sun8i-ce against hmac-sha1-lib and 
>> hmac-sha256-sun8i-ce against hmac-sha256-lib,
>> and as you expected, the hardware offload driver is slower across all
>> tested sizes.
>>
>> I also ran tcrypt (mode=400) to compare hashes offload driver that already 
>> exist on sun8i-ce against CPU-based lib, sha*-sun8i-ce against sha*-lib, 
>> and as expected, the offload driver can't outperform CPU-based.
>>
>> Given that, I'm curious about the longer term direction. Are we actively
>> trying to phase out this style of offload driver when it can't outperform
>> CPU-based code, and how should contributors think about existing hardware
>> crypto engine like sun8i-ce going forward?
> 
> Most of them are actively harmful if used (slow, buggy, etc.) and should
> just be deleted.  A lot of in-kernel code already opt outs of using
> them.  Some of them are never used anyway, even if enabled, due to their
> low cra_priority values, incompatible flags, or other reasons.
> 
> It's always been a bit of a mystery why so many drivers/crypto/ patches
> get sent (and then accepted) without a technical justification showing a
> benefit to an in-kernel user.
> 
> Perhaps you could elaborate on what led you to send these patches,
> including with a false claim that the new algorithms are "accelerated",
> despite them actually being slower than the pre-existing library code?
> Was it just the lack of benchmarking, or some other reason?
> 

Thank you for the reply and for pointing back to submitting-patches.rst.

My intent was that I saw HMAC-SHA1 and HMAC-SHA256 support in the hardware
user manual, noticed it wasn't implemented in sun8i-ce yet, and wanted to
fill that gap. I didn't benchmark against CPU *-lib upfront. I just 
assumed hardware support would be worth enabling, so I shouldn't have 
called it accelerated.

Best regards,
Woradorn


> It's probably time to add something to Documentation/ to steer people in
> the right direction regarding drivers/crypto/.
> 
> It should not even be necessary though.  I mean, "Describe your changes"
> in submitting-patches.rst already covers it:
> 
>     "... there must be an underlying problem that motivated you to do
>     this work.  Convince the reviewer that there is a problem worth
>     fixing and that it makes sense for them to read past the first
>     paragraph."
> 
>     "Describe user-visible impact."
> 
>     "Quantify optimizations and trade-offs.  If you claim improvements
>     in performance, memory consumption, stack footprint, or binary size,
>     include numbers that back them up.  But also describe non-obvious
>     costs."
> 
>     "When you submit or resubmit a patch or patch series, include the
>     complete patch description and justification for it."
> 
> Anything without that should not be accepted in the first place.
> 
> But clearly some extra explicit guidance/policy is needed here.
> 
> - Eric

