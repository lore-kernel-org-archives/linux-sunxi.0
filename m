Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940932;
	b=t5TWf22laI1LeQzXRpxO+61fyvrDeyAzwODSyTfRmy4VxMsQfv9/B5ezWFZdl/EErUZt
	 N/Suttxzom2j7z2um7C66siQIKcX2zkGiKVHW3WxuTym638V+25iT2ITWSmnajatizdxl
	 fQFYZVlQFhPHTsJCrNuYMbGdqfX6VTxBB9qscN0I47zvPBHU+llTFd/wQPfi9ByIsP/Mj
	 EbFWlyyB50NMYvOkIUw+J51kWHNmIn9DguNws0E3/zwsjk4jWDN+njpmNroOblk1R8eIr
	 AcPakcxCM8Dfqogdbe0tCKXyoZfb1GQLv0oVivKu/mg4ARnzZG0uY6YiFTOXpjvpR3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D3gX3nxhYJCOn8QlRTQIIJXZQ1rw4X5xROClyIxACC4=;
	b=RYzsCSv29+F5+A538TAj7qLtIDFvcC7o1gJPetsb3lHv0J7kE5M4h7AGoykCO1qpXKri
	 bepI24TTO9OW+sIoCZKaelmVfLopgTtXqxn9PpG0WJJ0S9hoLa3XndgaWU3pVxfF3Sdlg
	 D9gIPCGck2/kA4Z17y0q8lLQFJx6j6+DCTp6skLMXxt5b8oo6qjiahF4x1xLVWcO5tC4N
	 oq/81e7wWEEG/0PlobcVtelMjl0Srny++D+rKhgl2u8xifrQ+yMzDvb1jK0Uwum8nW/ym
	 AvBqapaO1z/wOyzjW2FEzMIC+0uIFzy4v1LVMIJA2EN4MTVOzcmb3cHhIrqzJBrbH5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbYS6yEb;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0E2606A333
	for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 12:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0E2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbYS6yEb
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so256644b3a.2
        for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 04:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940931; x=1798545731; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3gX3nxhYJCOn8QlRTQIIJXZQ1rw4X5xROClyIxACC4=;
        b=hbYS6yEbioTXgfRhrquH10y623GgUSLk8ocoPLM7SUhAuYmhtGX8UnkLsVAynjADCS
         GsmLEObshJ7GxYc7wBzuYO4MZ0O8z+teNDCi4nNqiBqojmxqIG8qaId7OsuAkDMdwYRq
         6tPDYX02ZAsmTxwJ1TRdN4SPDOyvlPy6Xrzdbcj2oCs1HBpBSJV2dC5y68I5YRtM7NAX
         cEgJZENRUEUDw+cHe4uz6P5+wQyjO8co7dIQ1/FxJ+FHl0F/RjIZFOTNLIWYdd49i9Q2
         29Siq0Mubxim0aO2+467tKJrins8Nz2w8l3Vw+IPr+90zkgEf+w088Q16GuBM/gMLCmw
         XLow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940931; x=1798545731;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D3gX3nxhYJCOn8QlRTQIIJXZQ1rw4X5xROClyIxACC4=;
        b=TaDnAtOkG/h0RH0hW5X2nHF91FnU3ZCcie8yJ+1IPkI76fKzzLZjxW8Sz+Qr78Awvk
         9/pAJ+LACaOI1b73SVY01K6u5yne2djiJ+jfBLxlvy+NotNvJkG8brFE6IjJZaNB7npf
         7HBAbNuR6/6kse8yMX7XCoXioYuNGNWwrYhgbrCyUnDrxWWA/PrYhHzoe559hw6q2WWq
         88Dal8AUNy+s1j1OUaP/5rOQZnyzroWvSJ8z4FM7xzXOEwodQ6e6IRHN1M77NPTCRZAJ
         46hiPsBkI5h9tpW8Sj0MXcSaLhEWW6zWloCOJ+uj3m/YkDQtyLBfD82K0kV0G8yTd+lc
         DLDw==
X-Forwarded-Encrypted: i=1; AL+hErFsNhfJBhfexWIwQ0ql4OxgEzTJFv+8AN7m/MhhNGhNbuCijBH/uaeFpHGasMJCWNtz0ZloA3ONyfrw3w==@lists.linux.dev
X-Gm-Message-State: AB4q+uE7Lwct6pvHWbJRbywKJGkFK1e6eELZszd8rLEycYil7BbIymOq
	wtxB4GisTEMK8JHTlvV5jfxdhtOqmUL/KGxSmhp++ssaF3q0uvDxkGA95sSUV1HF
X-Gm-Gg: AZFdTZen9BqrTMMVngkyJd9KElPByi21XaTSqyKF3r6PaZzZXq8K4QtfE0ZX8sDKZte
	2+dnZac91ITsFkkd34IzvoeGN8MkQbHzt1+WU+XQSMRSRQtqMM2q76ObMYKG54Fd4krrdEVm//R
	qpmbaVEv8adkpUTd5gODwVc9QbgowHGqMsRnopwPDFEWrAxUY3WU3wBM+IqV12b0nc56HP61Ht9
	P3Pd6H398/71L4uJLpb9cZFGR7KGd8h1egZHRyf/b9oGpJ/h1BzFfH1rxqZYdfCxvDHmU0gQGNA
	K3MprEX8Dy1wBBUMw9K1ko6LImQPolIK/n6GDnMQpyPuiI0+9Hb8FTfCLtOPvMCLKeuVESY5KW/
	bVq6SBJCxPumK37ZvqBaZNjU0i8PJjfC8UH50SFTtD1ZcFewy3yfBn/Z3diDwSc3L7kkKjtQpuD
	Gq+OOfqfEZl+ksVbHXYOKn2R1h7RhWhHYgsTGWZaCtVnce7a+kALAqkiKyx87ooTMHcaPsSri+D
	5wAiG9CgH0RFFH/OeFDXtATROqFhiVgRBTmvnC/kPKvZEOYSi/POeMFTS5BnpGb5t2+LXxme6l5
	VLCot8MkF9xfgT0RyD8kAahdEWiqgnnf3AnqnXyVMIhFEeyFMKfWEPvWsabBiHLyReuarQnL+JQ
	=
X-Received: by 2002:a05:6a00:3d0c:b0:8e1:40a4:f0fa with SMTP id d2e1a72fcca58-8f274ddc692mr1472915b3a.23.1797940930830;
        Tue, 22 Dec 2026 04:02:10 -0800 (PST)
Received: from [192.168.101.188] ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm8427766b3a.35.2026.12.22.04.01.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:02:10 -0800 (PST)
Message-ID: <b5e20c01-0029-4a91-95ab-8a0b450fcb17@gmail.com>
Date: Tue, 22 Dec 2026 20:01:55 +0800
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
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add vendor prefix for
 WalnutPi
To: Conor Dooley <conor@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Maxime Ripard <mripard@kernel.org>,
 Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1797812116.git.iuncuim@gmail.com>
 <3cc7f62fbe7a2e19d7d9a777da87e1e8018834a4.1797812116.git.iuncuim@gmail.com>
 <20261221-detached-santa-a2c2e1a3a8e4@spud>
Content-Language: en-US
From: Mikhail Kalashnikov <iuncuim@gmail.com>
In-Reply-To: <20261221-detached-santa-a2c2e1a3a8e4@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/22/26 04:15, Conor Dooley wrote:
> On Mon, Dec 21, 2026 at 08:45:31AM +0800, Mikhail Kalashnikov wrote:
>> WalnutPi is a single-board computer brand of Shenzhen Lingyi Electronic
>> Technology Co., Ltd. Another English name is Shenzhen Zero One
>> Electronic Technology Co., Ltd. Add its vendor prefix so that board
>> compatible strings can use it.
>>
>> Assisted-by: OpenCode:DeepSeek-V4.1-Flash
> 
> These tags are nolonger used.
> 

Got it, I’d missed that

> We do not add vendor prefixes for brands. If anything, it seems like

I was going by the recently added ‘teclast’ entry, which used the brand 
name; I’ll correct it in the next version

> these people (based on their alibaba page) use "lingyi" as their
> shorthand.
> 

I think I’ve seen that page on Alibaba too, but it’s a different company 
– without "Technology" in its name.

> I looked at the walnutpi.com site, but nothing there seems to mention
> lingyi. I did see mention of a 01studio though.
> 

"Ling Yi" means "zero one" in Chinese.
Today I asked a company representative what the correct English name 
would be. It is Shenzhen Lingyi Electronic Technology Co., Ltd. I think 
it’s best to leave that name.

> There's two company names in what you mention, I doubt the walnutpi
> brand is owned by two companies?
> The latter seems more plausible given the stuff on walnutpi's site.
> 
>> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
>> ---
>>   Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>>   1 file changed, 2 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
>> index 5471a06f93..f1d53eaf9f 100644
>> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
>> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
>> @@ -1887,6 +1887,8 @@ patternProperties:
>>       description: VXT Ltd
>>     "^wacom,.*":
>>       description: Wacom
>> +  "^walnutpi,.*":
>> +    description: Shenzhen Lingyi Electronic Technology Co., Ltd.
>>     "^wanchanglong,.*":
>>       description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
>>     "^wand,.*":
>> -- 
>> 2.56.1
>>

