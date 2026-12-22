Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944523;
	b=GOmrlvrriL3Fcep0n/tYUKltyA76H9YJTVKJTrmSvaBGLg2sGny/FHVNnfg+Y1TAYsOC
	 c/STqhB3VagkKQPb5qXvR+rjuD1BkWZwK+bXS0KgvSkM/FpsSn3Vips/byEu0oIb0sm8S
	 m7CuEEKeh5+23uGBFAnYDM+C/vptzWE9+zQ0shPhUpsSvFOszYM8UZCy/5aaRZlTSo+1A
	 lytlKfvAhzJjrhWM3RyjzioJm9jzNxFW6JHZbOSwNOZ2cG7Fo894E+j7rTd2kny1Xtm6A
	 sN8J7BrvtfIquPLDr37DLtLCF9G4zi3/hVo6PrlQdpsGvs9I1Gv37E0XcjqMP+/8ZKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lLsGT7Nz7dkZfZu9r/5ymq9eNX8mDlaZ11ks5RhkIZY=;
	b=1/TE1N9BRZf3Xb7dI6c+98sTLGguQLQguOyu+Xq+6vcLZ3yKk9eK2eR0B4ETGHxmFqVh
	 N9qL0nKeDEUh4uXYW9DSIycT96o4x9iEv+JCCVFyb5xOEdIk3Yec/OAfYH3fn9GA4N3pn
	 W0o5A/fkcXNXzE+/S466DYYdirhggO5QEkDHO8t6sDEKo/Oxnhcozqcgvs9FDWtroa9mT
	 vInZz1SH0oxHLgVZesoA73ypiyhv+yKCIXfrjuQRmQmBoOlPSIpV7hDFmpxzeAc7nsKot
	 dZCbHvOuKgwB4JTBnnsjiFzIPVTMhpq/UqMyQ/jZsxkNskhcsIL6JoGwESInujoPqYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fnr0sNbR;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5D8606A31A
	for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 13:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fnr0sNbR
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso349228f8f.2
        for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 05:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944521; x=1798549321; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lLsGT7Nz7dkZfZu9r/5ymq9eNX8mDlaZ11ks5RhkIZY=;
        b=Fnr0sNbRmaYPsEUAwwvh9mLTA0jG6Q4c4wkSLrOf5tLUpbAEFGvSlsG11WVLg8samw
         jGpUPl5/yUXPBkm/aZRRBhOZFN6ECFGYbjR+u7YmR+6CE5Z7OcVTJi1z0Op66D2q/Pup
         UY0/m/7se1ohJ/4VL56f/JZV5IZ8epQKazo2Ic0mv7GZBts9mZ+8+Xw6afl3xRl7ODIn
         r932ZTAlWXk8nfOG9tNw2oDRFG8Q49cjOzfZ04eF6X+HW4OlCMjalQr+GdcW4KgnzWI+
         gLrqzoMXtH1ZKW/9kL0B5OWxkbaXd4gPB5O1SQRbyFJwac98ffWT4YSH6cDeh+vxW7jO
         h7lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944521; x=1798549321;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lLsGT7Nz7dkZfZu9r/5ymq9eNX8mDlaZ11ks5RhkIZY=;
        b=TpUFkrT+Mkc0gzUQR9FcLLJDZ45DQfT3wzRIwSxoVnWz+8V7VxB/04WkVzkQGblvbF
         S0rq6KV2Md+Hkwoexqdc/a3XMpw2GKIASVDmIPXQKzCt68gZaEcf721T2qsAWLI05pcD
         /13aLCs/6gqsRAqKN3bWug7F6h3Ms4JQpcirXiy3PreyoS/mOAZSmqAFRRnrwURHDCca
         38R7lNzJIbhnLkCCnLjN6rLhOyz69t+EuSJ6LCx1NKDH5xC366CFtXWvEe+UwDYc4PfD
         Bl2ff/F+ihW2yKzxLf6GTAd0KndpLYFOAvhlNNlpFg4JOeYzz96vY1T2VfoTX6CWqRIr
         NDxw==
X-Forwarded-Encrypted: i=1; AL+hErHz6VCo/+j9ZuDsjlgOok9U0CPOgZebZ1DFlI26J23OgNXqfbwhuRf7Nwf6KmqNsHZ9yMYOOwvwBU66gA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFHMwmfBf3xD3ThKXHE9vkXZA+g/iTTATbYF0UXbzbC/7RZ0z/c
	mCVg8gz37cSadTEMbi3nD0TwXcWzfNX45UVXShf04M9nbMcjL82D341n
X-Gm-Gg: AZFdTZen/ks5FhYhSI/XR42fqYpZ92WhNLNzK20sgccEuJHrMG6HJtPPd4TjGETHl5J
	2AjJXaYJBxVIVUYV2eqSvefdv0p0mcWFuxzmVlhnByl8DexwXTK7/YlgJEY/RMwPdvtS10RkY78
	1hpf4mHigbls+yiyaBrRaARgQjzF0tyrLaMB/QmFaMWev/HxsZZYJ0I8BHS/d8wF+XDcNGdOXPK
	X8c+SPURqqQNJKjqzWGIl26rs+rQR9M5Z8NmAztwXlztLvD669zTt2mWcnXj9w6fN2m8V/ifZmn
	KanttHtwsPpjXPP7Qy2Ls/fTdPWnpwLjDJXYBzGO9WmEko8/XdinP3HPalhCa3arsUSNOPmLjPr
	TgRZzF3vFamvl0qvnOj3eu/MVld//xIOo0StYalpxv7O10GC3te0YaWxUVsY5acWPS+4hd0oLN/
	VwdPCUxlCStb0Fi7lrKouJurtAsm5RlIJKRL4Elyl4795G+HjU4C2NkgiOjMtOldWssW5kY9SzL
	1xutP0e+pHEILZnHEyBH+5wtmQ3VXxFOUP+LG3rc/BFJ/8BnDN5oLQi16XSojrAOxZZwHfIQO9m
	2mNdYFzMI1yP859gdzDDUu7s57s48LQG/fxdL0DIo4bL2BZ9IR/lPOt1Fd9M3/pE2FKgNSkSVgz
	h9LWq19nHBPdmLcZaqM2aqM/8pvBTm0zSa/LGWWxVaUm8uTlJpW9ITRt7rTH01S9YuDfnhdjCGZ
	QBDvddfG3LNV5s
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr35294815e9.15.1797944520711;
        Tue, 22 Dec 2026 05:02:00 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm215527285e9.3.2026.12.22.05.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:02:00 -0800 (PST)
Date: Tue, 22 Dec 2026 16:01:57 +0300
From: Dan Carpenter <error27@gmail.com>
To: Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open
 parenthesis
Message-ID: <ayp0xSla3hptcnmS@stanley.mountain>
References: <20261222123943.32535-1-lorenz.b.barta@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222123943.32535-1-lorenz.b.barta@gmail.com>

On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> Align multi-line function call arguments with the opening parenthesis in
> cedrus_device_run() to match the Linux kernel coding style. Some lines
> exceed 100 columns due to long V4L2 control macro names.

So, you're just exchanging one checkpatch warning for another...  The
original was better.

regards,
dan carpenter

