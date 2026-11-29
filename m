Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795935067;
	b=Mt84vRbZKJ8HyUV5RFX3Sa0R2e3OzUNCRkaeap045IM4ptq7/N3xOgKA2PFxLgoGE+Qy
	 lSeq8S+V7Wa/bOQ5YSKrLbJ2AC2NvLbc6PiudetUD3SJJzCxX1eozZAvd58LuaN05ImNl
	 v868vQSRPZsYZr569DBIC8AALZiVdk+otslrGsv4shq+9HZtqCK4aFqRKvtoXmxF+jcXI
	 FU4YeNMWtvrLBKlvb77BMmhlh4EA4xL/YdXzcy+HRWBcscNkQ/M1YYBGf3LZPQF07Mkey
	 AJaZCzXu6B7Epqlz+8SlAq1B4eNRPF6a/G/SEDWyFQl6B7kZcxPD8YZ5xVRDn4UTjMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795935067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
	b=rNzmgrhXZW2dP7jP4EuVt6p8lbPITEGHlOM7S//kFks1pKTt09Jo023L9KVnCb0KL6AW
	 Kikk8b2CyCUamDhJXOVtnT1ATll+Es+fXcoqqOstRP5t1oL/ge4yiU9RfSpe6ZiQB2O6h
	 JtqAsvXkTjSE3PoqsHWJayPZJDjfr5x9f5UVqnwhKLtdWxhXKgedbeyxntIsUiG1jDTFG
	 iwD3vYkTX4vfcrncLJkFKkou+sKo3TjRBLN+AKRupdNda5b+DEMW4cxRR3dMKY0AVLciy
	 Zn5SethbrRMhXTgNUoKYrqzM6MeTRrCjImTKcXI0TMewD1imWkkVZjDqiaKFk1m4hNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSFHxr2+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63426606A31C
	for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 06:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63426606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSFHxr2+
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3866a784546so13269970eec.0
        for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 22:51:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795935066; cv=none;
        d=google.com; s=arc-20260327;
        b=HH6gqStNQ033cXam/dnHdhbOGtlsJ8xWk2l4aHSmYOcDyO04L2T1Vr7e8df5xmpXET
         mlyf4hiqwBsxBusiHU1lI+enJH4BFPv0vdF6KEtNA07u/xmlVKHTfx11fRuabT/8vbvy
         bdgOzD1xjhWxKooH0BGbXpNy/XZup8AUYSaVIes/7Lf+uqVrgWLMnXNKpo/ixcoZQ+zP
         BRJCaCLUeeNJcRy+g6l8LtTvsbnXfoHzkI9VcYhcrwxHez9wDWzTOsUl2uH98pllmU20
         1tIJ908Fu/fznFd/7ok469ivmEOCahq+OCD2DKExahzhyXU29UubfhQS2IHa11pOwCcY
         A0UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        fh=r5GK0sMjxetK128Jk1taYkqj/OuVUbJxC1HGgel5zcw=;
        b=a/VlCVV2iHXGj7+2Oh7eUW6X2jIymG9Bab2FLuNM9y79HC+50+mXvzLNE28d5fbVHo
         4zWl0cnOiUOnOwrXWGl/7NS0Fw//z0s33LNVLOUggOWIQT6GXgfVPZyRNj3dwhAtfY/H
         cOMYUhTcBCpHzcGI8chsA6b1WC2xxSRAgu6/X+v5yr2py2k6YDPbxGsqSfAoH27c3FtY
         ha20Z/Wx7T67Tn66EIjUvSwKwUH5BOEGv7MOM9XaCVkj+TAQZzU+OF1pyecS8RYez7TM
         CigqWzDxHFVMKTwhfGjCRFftKX9w+59yifn6v8pLNIBF757kzr4lXSJ7HnhMTbQa0uo1
         2goQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795935066; x=1796539866; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        b=iSFHxr2+sO3/D58szIf5C+c8qDUeH0VPAOx9ssxvGlvyytQ7d/2ecZwQvY1T9yPhu2
         XNZdfPTbZWEPojkC+WA0bBuu7oZcTeuilxl8QgnZegloiZGqeWCOpdwJL/JGqml+4wZJ
         O0kyOI3+X1dqzPTiJ9NuqP9CDKz6d7YxqhJB1jF1263AO9FbQThWCJxKMQg7W05wL4yG
         PeJ6hDEot98tqa7a4T1VWxPXYlF18nppeSFGJHb94eEagyWilcp8PDkamX1X71RDtyah
         VDeOZeA2ff1BKgpHB5W/dO5EUe6cfylLmKxTdhKpryXZFMRoMCj1syN8OoTrHNChqP5H
         GGUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795935066; x=1796539866;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        b=OhNtW54xYR0FC5HFSZv64JrlYzlReZKCehEXd7RjLycR1Gj+DtiYx7Dheik0/EB0cK
         4GzwFTAVgcQxjsAJlayK5nHWhYtUU5AFXW6l105DKoxjnEkNQKxIjnOzCIqZ8Ub/jBqL
         WDwGnQsOcSQnpJpvquYq6Rn5NaP0M+puCKeZT/31HVyO30zRY9TT7pBW7o15+IS6qYLy
         PyWPDCZeAvC7MmCoM3fZfmko5QLMNEtz6r4DV/sIEzV1UNGu8LJEErHUUq2AE/PGy2dN
         F0zGU3CoUqabWch1d8aq78tDyvYt1LPmvzYTiB3S43jB1aU8H1C6sz8zqYzgjtgtrrUo
         +ONg==
X-Forwarded-Encrypted: i=1; AL+hErH4l5b8NpLu+x68uB579OmPpsfDMAdM/qJwEwO+T2PyfKZLJR93yW+9/NIY2y2zILq27BfGMwgafH8bRQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+0hiBrbLvE4Gg4s4wQX2Uqht1/qSOdGw56ITO9cD5KtxRuSPWs
	w5YeJYoqpzZkdS0LGlxtdakXIsgLOdFGB7Qp8LfgHk4sW+RNtDXtDegvGTmwFMDmCMQ3vTGi4FM
	jmnJPzQaOb88is469pLEOigPaMewzv2I=
X-Gm-Gg: AZFdTZfJNI+xUZNA7T04GrnHxiugjaR62oZuwNKI8HzgHnTUV26y6WLkeQyixd6k0pW
	YzHWdk2Zc2vu10km8jASSEWrqLSw6HICI63kuGmNhQfLg1BeYSZmO6tf7fsjQiaDCPYTQyYVEj2
	xA0quDZrRNQULtF5PvmqMTbQmrXBSmrCEx9cPhJk86kIw244W8PCVkfp28nEMJUE2XHjUJEgx1r
	0tzrg/5ntzaQOXaAQ7S8pJmVkwR3VqmVkEuBRlUWWnndDKlJGmQMIlO2CMCE6YySU34NZCA/1Tb
	MfuaYB15nskpeCFZNXViB0RgFtfAaKAldHY0KvvlSJiQl7Smmjlf0VP60pJIHfeu+AVEyGXZgDY
	4lFJO+SSijn2WxJFWlEYkrBvCmhrTpwe1f9dm
X-Received: by 2002:a05:693c:20c6:10b0:36a:15ee:c20e with SMTP id
 5a478bee46e88-3869a150409mr26456734eec.33.1795935066509; Sat, 28 Nov 2026
 22:51:06 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125072124.2997511-1-prasanth.r@lineo.co.jp> <8497d7101dc7524be91edbaa5a9face5@gmail.com>
In-Reply-To: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
From: Prasanth Ramesh <ragaprasanth@gmail.com>
Date: Sun, 29 Nov 2026 15:50:34 +0900
X-Gm-Features: Aa3M54q2FQJNN3q_psb_b3Q0MQlfvUpxHd3osF-qzEHeIEqR2QLsibhmNAFeyVY
Message-ID: <CAG7eodFoS8bihNBXPLJZKsbNiDNiho8OjWV2hciwVAB5UTOdZw@mail.gmail.com>
Subject: Re: [PATCH 0/3] Input: clear the wake IRQ on unbind
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, Hans de Goede <hansg@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Support Opensource <support.opensource@diasemi.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
	linux-pm@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

Thanks for the suggestion.
Patch https://lore.kernel.org/all/20261128232509.3175087-1-ragaprasanth@gmail.com/

It checks dev->driver when the wake IRQ is attached, as you suggested,
so the PCI WAKE# IRQ is kept. With it, snvs_pwrkey and rtc-snvs rebind
on my Sabre-SD without driver changes.

Thanks,
Prasanth
