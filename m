Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421333;
	b=HErwptpWtChSq4fPu1EXG68Vef4mP444yvFbm15hqeVmF9wCHtgIEZXQ5y3Vh/yi1T3t
	 4VEL7KUw6O3hCMwYG6S6Du+OspLkOQdEQN4oiiCcUPLBLro9ECKx3WxKLGnJ051Bk8f0W
	 //bfca1L2w91mUFIWX8ZxyS3y/20f224ftBIOon20s35vF3QchZSYupCuSgzcSVE1onFE
	 HqRaBP6bnYW9QI1nIe211ib02cBGX21Gdps5jRYGONejw2oXn3JpM13GlDRaxyfXYtdwC
	 DTUSlYcokDavRD5ZowvKtvkKHM4U5B0Jqj+Fnm4T6mIDupTx1Mna8dmdc2OBmDtBSwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=;
	b=culsVchOqTf2Zo3p3RgZrPJcxOT5tS6xsUwHDQkgJ1WbwYOVderzzNo6OQgWLWZf6O5d
	 VZU/0jdThbu0lM8bxPA647yb696oekqCVwXnSzDLw/H46K/X9RpjDGcBFXcgdP/sLbHuJ
	 m7Nrek4JHE+XO+LL5sNs6BSgUDWMouIXCnICXhngnelhVkO6LBcu2GmCMe1daINAoZOyZ
	 gqWJFmVEEClQOqH5WvXHCHH8N7WB8JV3mJkfQ4Dvk1cKZP67MjXun09XBNHMNN0pUHGo7
	 gYekG2r/SRyOAy7+9IKa0SZOIlCosM/EecqJgOXcOqwhWnw1AbTt+VOdQ57mahwyGYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBH2OSix;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA293606A326
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 11:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA293606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBH2OSix
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b931543721so1080938a91.3
        for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797421332; x=1798026132; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=;
        b=RBH2OSixodLeNGjM7seYQjfoXcugYUU0UAjxe4gdXKTl/odpsqpPFi+a8HorBIAiwU
         3Afvoc8wG0D3Fr7RfiGO9L0Zr5i8qqdlZW7c/Iu30HGFckdefOq6ABjAZ7rsvs/z2Br6
         yQF8O4udHHFZsf2vaHoy4oGGSETtjlGsOYwZCzL9Hdi3YG5Hx2uiQa+bc1Vdp5WhsS3a
         WJtGbPyfjkYIFuTXW0O3GUs+j53mtffHeuMWaga5DN0KdwjfoQVVqafV5U4937szKBqM
         h7GBtzScUE2Aukge+xz+ASSBgrNh/XGKD/AVd+UIFst1n8mVQdJLyrNYETOxDylgjcQz
         VqaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421332; x=1798026132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VIo2Ty6x4CNnWYViEKt4jnkHPCzH8B4faWA/c/mc12w=;
        b=bFCeJMoNzimKUtboGM3PE6cUY+VfvCv/LHbemDCqb6795+7Nd/wffZ/t0IVAzGNxax
         6pojAr5ONxjMjQfdwCqXtZ6IA2AC3sEq6BhxEsPSj3LNd7wOzCTuEZj6BVqK7qkUf+4X
         gCg3tbIav15luueboB/osChAZL3/bIfTd9DyjD82avdf5f4cTi6xJKOEz7bHeIMKuX9e
         OaHl5UL7/RAE6FmB+pmVfgC+aP/8zBupr4gSVgKLKmLcmvq2n7NScrMkesJMmGEMij/g
         qp5UBLTqpXltubUZTpKvydoPIYkTY0FncVA6q3i/eyevRuH+pff73g+CMC92unmdiz+P
         OeAw==
X-Forwarded-Encrypted: i=1; AL+hErG3QDV6FcnecCL15MfpKhlUVUw1ag8ORVuo/ivcbQaUcQJH0hPxy0xMjxDFtn1ZI0ODTI91JZD80n42cA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGhCXxdwLPhbaQWRD9u1QZa2CGaqCWnBvla7WhhIIiIj+mr2zDf
	XtFs8LItHocu1rnUGA5uJSLS4Ks0bVvu6sqoIYJxmy5O7HRk1YPYoLId
X-Gm-Gg: AZFdTZfSXRjUGMHxEQHYVGzstMwDYcIHt6K4XUsXCEW8ba+faDE0m5cvXplPXOFBp0i
	eeoqBV4g9LwTnAvSLWpTSVJgOs5jEMFtJFroiEzGN1AA1+dX/pm2+/7HGuiMPbOBR4hFF8cXiX+
	to9fwXqG+jDHoKhSOSPZUwTMHeL/Zw4DRQUzsmEu8RHdI6Fd97eBLALWk3hQ+hqavF0/JhuyBOP
	/0X7DeafBB+40QbXJUxLhK5hLl/+sNcJfAycxdeF1GUV4BS9HJ03LS3EFGqazRNnaK7xnEmYlqZ
	zT/11KAqxEOn1r4esFcIcqIho7la2Wjmj5PWCxsdOdiTwlLqW+XzUjVf4fKaVgagfBpfc4yTSlj
	iKJ4KG49MEB/LaYOah461Poc5XqTqe8s6OhEfl9LE6aBvPa2HYAjiRAtdDMMdc7h1R5MKjarz4w
	S0wVMdwEidnUzjyMrEaX5zy3/pBuC1KcdPCUhcwie7l4sqPzDkxaI19YO02XaiagZjRQl2T6/n2
	3n+shRaHYUaUZCJkRyJBtv6wIqGQrvkWnn7b7Zlv7bkhjBOrBA/Xw/53rQ/qQzujiBbjRd8ol1I
	iG22YKgyAP2om9YdaLM40n4siFF2dv2IWuqio8EIg+zbry/ba22PvPC5mm42VJxBwIlM5XMzJd3
	7OZMlyQK/3F58TV9BfLz3kAjT0PyILaGzlRCj2yl/31s=
X-Received: by 2002:a17:90b:2544:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b94602e684mr2363446a91.18.1797421331924;
        Wed, 16 Dec 2026 03:42:11 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm9715067a91.3.2026.12.16.03.42.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:42:11 -0800 (PST)
Message-ID: <6e266823-66ea-4f9f-b6af-1c3cef0c36c2@gmail.com>
Date: Wed, 16 Dec 2026 18:42:06 +0700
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
Subject: Re: [PATCH] crypto: sun8i-ce - fix comments for struct ce_variant
To: clabbe.montjoie@gmail.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-kernel-mentees@lists.linux.dev, shuah@kernel.org,
 skhan@linuxfoundation.org, me@brighamcampbell.com, jkoolstra@xs4all.nl
References: <20261209165942.245898-1-woradorn.laon@gmail.com>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <20261209165942.245898-1-woradorn.laon@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 9/12/2569 BE 23:59, Woradorn Laodhanadhaworn wrote:
> Update the document block for struct ce_variant to match the current
> struct definition.
> 
> Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
> ---
>  drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> index 468d99bf5bf6..2404f5c9b106 100644
> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> @@ -127,10 +127,11 @@ struct ce_clock {
>   * @op_mode:	list of supported block modes
>   * @cipher_t_dlen_in_bytes:	Does the request size for cipher is in
>   *				bytes or words
> - * @hash_t_dlen_in_bytes:	Does the request size for hash is in
> + * @hash_t_dlen_in_bits:	Does the request size for hash is in
>   *				bits or words
>   * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
>   *				bytes or words
> + * @needs_word_addresses:	Does the hardware use 34-bit addresses
>   * @ce_clks:	list of clocks needed by this variant
>   * @esr:	The type of error register
>   * @trng:	The CE_ALG_XXX value for the TRNG

Please drop this patch. It is superseded by 
https://lore.kernel.org/linux-sunxi/20261216-hmac-v1-0-c8228105579b@gmail.com/T/#t
