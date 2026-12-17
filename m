Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495333;
	b=jaXa8bVzRD7ugKPX3VKFflSzk6oQUWR0n0BvgAbzFkE1fW/C2qHadu/vR5dvQ2gUvrjH
	 /+2QwrkezZcnydJAXWBEFJUJOnUCdqlsDTUWtY1DuCbAih5fH9k2CYKR94K9ny9Ce3wjV
	 VQaJVaipj5EqqM6eKrvOolabi3hOPTjJCOx0zVsbSRPJuxhUA4Lfv7wXp3hf4X1OydGZO
	 RNb3QDVzXg1Z3gtHB/EC9Rm1JE/v6n+XQweKDvFNDwxwhQHogq3STM5mr9iXToBuy8eZV
	 E1KOp03ehNH7DhvBhKLFFFpQkERUXpk8bRw52ZV7q5wNyj5Au+cZGgKlXzSCKhvk5+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LCJAF93SS/Qbx3ZwDNtJlsVUmfLJnU1MWjSJDy5Lvww=;
	b=1wbzB6W6RBqYmQpglZVfs0EKLR5387xQeH19UvlWOCv3LmftnHoJHAZMsMZngSTiKe/S
	 nnZPVtraO/iTbH9foYHIACKrIjo/9u19QvWku4AyEEk98tROaCCfcMnA3YnCfwotVo/qB
	 ZNLc6vk8QZrW/622fjEn/rxPXqhnld2R1cdf1EeUbA/5GBhtJCwn4JDv9eBcu39VU3WZN
	 3sL1UrP+oGYk6wpsPAMjYRUS4Ntj1KX+JY6yn2/BJEIAs4EnWP6eeCftbET3Ep2H1n/v8
	 1BNcx13WMH7QUssL0RVv0cK1UkTIBH4eOtAOro4W5G5WdmbScA9FvEq6t6DOatKukdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NeENZI0C;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A84606A32C
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 08:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A84606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NeENZI0C
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so321859a91.1
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 00:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495332; x=1798100132; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCJAF93SS/Qbx3ZwDNtJlsVUmfLJnU1MWjSJDy5Lvww=;
        b=NeENZI0CyrVMl8UhSpgDE1rebwe0kNJZkk4eFDHnhl1JpyC1cRCYSMQ/WDea7V5Bxo
         0k0zhpdNi7NIM1XjXRxkJfQTJKenUPZppnpA0oDOsed994U2/PNkazbRoKPBDGrntAg6
         xexEE1UfcqHF+Bt4bFU75wY6rQsbTEsOC0FpuWq98kMOGKfpY2CSKvJGlqqUv2tWSMUR
         2ir44hVAMioCGHVABS5hDXwKtXVGNGD4edfx34YlUXk2RdcQ+j9CJUvpbxopRxEG8S4O
         +ojNn9KxvWC25f6E83KRYlmfMEW1MYz73BA0kAeFxc2EeeHUJhPW5G8gWFgXPXrOdEKp
         ss0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495332; x=1798100132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCJAF93SS/Qbx3ZwDNtJlsVUmfLJnU1MWjSJDy5Lvww=;
        b=OS6/iHFNMufgJEQXuwGamV/2kojp+cs+n4I74Xv0wfia4pw4k8e024zpayTpCoikhB
         OSdy6c0xsBwGAKmC+lvuhGBIHr9vaTn3euyz/F1/TeDVt+uPXYkvfzlWsWboy5JamIsw
         3YwOL3/N5+/5xFg6eypS5vMYtntf99ANd1tPnnu+p+Dxc780dNXNZx+ZFy+JQVjVoJoe
         V+ZzrXdym+NHszKCiHbNIn2kTMBAS6StzLtL8kJujFwnS+YVuuTBO7lDsuaSAvmw4EZh
         SYVGctrdZ4j7huiMvgmBtr/NaVHOjTpJHr66DEHd5/zDTVV9S3Vx8Pkhha9V82QcDVMn
         1vMA==
X-Forwarded-Encrypted: i=1; AL+hErGq4lgdZwt+skLPXYhxFYtSuj6WJ1JUYxwdk3so8KUaLIhTVs44rt1go6cS0HKBLTIqz1NQM9hFEV7dTg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGfHrmnbORqCmju/3ka5Xsn01mhNgnksGHcI+vluOarxE/LGRH6
	+MtHWNskQAwYTmLQSv5LwPtcJUnPTTwcVX+ecQWND1x5fjFB2h5BOywo
X-Gm-Gg: AZFdTZfiTenWq9GAYWcyfo7qqP/YwXY3QHKVyPAESCxdtJf13wUi3PNM9HqWQKbB2oA
	+bsyAWc3pvitpEG3I0WB8M0RR/l4zcjqtHfVrKAPanS16NISIwn5SCMH4PnF16No9Ct5U+Tdcub
	gifMMSIb18sRf6aQ0TlVp6FZ75dQ6ErVTBg0+OVtyS/56RYqz24LkCj0IoOlz9lf6dgPfpMhBni
	1LYa9HRlp3JgimLJZi/anoik0sCvN0LAQT/ahJefvd335se9RG72KOi/3FN8hKD91KN0D9qXL1D
	FSCC7RuLdPzPm8MbiDiLPE/DEXrUdKi9zDuBPR7IQBU3maoqZVNQ/kV2BuODzQnUu5KR+yUPm/F
	8CINjZN+z5UGAq49yIff+3I1MxxuJwNcCDRH3jRlJP4zIR2p15AANdY5aviavKt1F0Z3rwIn3uf
	9XbmGMIEDA7Yeo+a5sXbj8Eh6uVQEd3VRhZ9/aopJu0yH6sCn+YUKRCAhV0lrI+IsOGaOQebOWm
	lklBhiw0hJcg0eTXqgg2VkTYEugeQybFTmFYPTUSl6jlpGYtpV3DoUDOm4lrb5LbFNeJAur1gF8
	TFOxGdwA/ppgsGRIykBHbitW4nbPWO+Rm08HWMwKn/fKWwjlKIlstNZ/OXxiPjFZusQxpaQFP0k
	JPOIdHzQqvb0xya0s1ZOBUFiykNRLBxlDOlllV1+AfwP0D8odoofBByWOeNWKsBVpQw==
X-Received: by 2002:a17:90a:58f:b0:3b9:4632:5772 with SMTP id 98e67ed59e1d1-3b96fe3ad33mr651026a91.16.1797495332319;
        Thu, 17 Dec 2026 00:15:32 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm15257440a91.11.2026.12.17.00.15.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:15:31 -0800 (PST)
Message-ID: <d0a18e6a-f10a-442b-bf4f-fafd40d7e146@gmail.com>
Date: Thu, 17 Dec 2026 15:15:25 +0700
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
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <20261216195526.GD2008@quark>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17/12/2569 BE 02:55, Eric Biggers wrote:
> On Wed, Dec 16, 2026 at 06:34:24PM +0700, Woradorn Laodhanadhaworn wrote:
>> This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
>> Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.
> 
> Has this been tested with any specific kernel feature, with benchmark
> results showing that it actually improves performance over the existing
> optimized CPU-based code?  In almost every case this style of offload
> driver has actually turned out to be slower, sometimes by a lot.
> 
> Also note that SHA-1 is very outdated and rarely used anymore.
> 
> - Eric

Thank you for the review and feedback.

I ran tcrypt (mode=400, klen=20/64/80) on H618 to compare 
hmac-sha1-sun8i-ce against hmac-sha1-lib and 
hmac-sha256-sun8i-ce against hmac-sha256-lib,
and as you expected, the hardware offload driver is slower across all
tested sizes.

I also ran tcrypt (mode=400) to compare hashes offload driver that already 
exist on sun8i-ce against CPU-based lib, sha*-sun8i-ce against sha*-lib, 
and as expected, the offload driver can't outperform CPU-based.

Given that, I'm curious about the longer term direction. Are we actively
trying to phase out this style of offload driver when it can't outperform
CPU-based code, and how should contributors think about existing hardware
crypto engine like sun8i-ce going forward?

Regarding this series.
- I agree that SHA-1 is outdated, so I'm dropping patch 3.
- Since hmac-sha256-sun8i-ce is slower than hmac-sha256-lib, I will drop 
patch 3 as well.
- However, I would like to keep patch 1 and 2, enable hardware padding,
as free up an extra sg entry is still useful improvement for hash that 
already supported by the driver.

If that sound reasonable, I will rework on patch 1-2 stand on their own
and send v2.

Best regards,
Woradorn
