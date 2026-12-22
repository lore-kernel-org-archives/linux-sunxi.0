Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947826;
	b=GhC+Xq5P7BTI9f0cXVH/5sk1YfkZLc8nws3bzzuGhIshChJu7+hZDGwe+FbDNFwNszAp
	 7+LNbUjft3hCJagmsjWXuzRA7Z/Emjti1WsXXKmArK0jDUgMVVWHmkwvdh/LcP+xzPMKI
	 p+cQA+64VE1kxXx8EJWWsvbbvHbD+ScMhoxbCd1/9YL7fF6fEz9kVUMEq4dLeeyl0ZS3j
	 7PiAD+0+kB2FClmgythnUeuNJk6Ys4mWVsBK4yXND/ilglti7yPmZ1NyMte4Qanozec5M
	 pYvqsG9YjpuJ6vw7vKUf0QJXfuTaSXJdgvvsSoHbEk8ykq0yWceXS/yYTMuSYFNKTgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=3CejPooNm+IvWSFEsIQphw0suysTyxh3ikJh83YcSMs=;
	b=vEg2wdbgMBSy+eGlVQYwBK8STrm6epo6sW9mKrHyH6n2OrW7MfTwc+w1kDbdNvYeKXJn
	 57PL610lqRljd0oH4pOQZ1X2PJw2B0aLJC8zH2E28B5zCZbpGqi+4YZIYR24oN/8uGNMl
	 8PjcvJew/LK2Objq6JBixlOksTSmF02xjTm+jldXJH+aZVtBminF6Njn8MB1cl+JFhjin
	 ISLOrR5474pPY2htP27gdCYzYVXpoxpTLAwRDHwPMG9UB3xSPC9tSBVzixsmf88n9RsV9
	 mawQmlF0voLzFwHXTxiAcJB4nUP0tY3Goe5Zdt+MoEIb6gP+sboxSrXXa/hcEi6Z6xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7XhWNll;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A085606A334
	for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 13:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A085606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7XhWNll
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso466477f8f.3
        for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 05:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947825; x=1798552625; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3CejPooNm+IvWSFEsIQphw0suysTyxh3ikJh83YcSMs=;
        b=U7XhWNllTb7jWOBNPXep/cJp/XY9/MfE431IICeZIWRYPAwU1ieoAEOFzG/Xf3JFX6
         7he3u49NePr6QMpMxXHirxauDurh2Uv5i4GYFxMyCL/k/urngQNENWzfutGAdiQxj9LX
         xe5ZdNjHd6qUKlvzMQV0sPPOIAfbiV7O52uN5DmYrPN8jLla+NTx13kR44TxPbsLuX91
         Z0sDwFRrwichl7OU8enHMiDS+tl5mwEdmyIuIQUzQJ4rpd54z2sw1e2n4O/1Tk8rIQHW
         IcEruvhsLLWwfctOjA09kBe2Vyc1aPyIqihoXJlVUFuVZWmSC5wqIRwREI95bBpZApL6
         gwNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947825; x=1798552625;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3CejPooNm+IvWSFEsIQphw0suysTyxh3ikJh83YcSMs=;
        b=i4dR1ycZVsh5nC155TaSS4ELBhkeEXxmy4zTKtmCa088c3/z5mQ1rdBy5f2NivNNp/
         OKbQB4BZXlLBEeKAz0VWUvsBPOd8Mgnqs2Z+dje8gCBACr+3KHpD92Dq6UZDUNGUqQA4
         8xupeokIaiIHmRkoQMVkyWMOq8BZrhik7eOiYaN/Z+8YNX0dQX7d2MmmWdAaBgOK28gH
         dJN1Gyilnsbd3OChnkD8VOJKcS9IUqLVqda8p2HmVdBB5PENICHMwZkXWk2SbZFl4Joj
         mZs3HBfhf7v4OxnlamYTgJg9fqdP2huzOj3Kh/FYVShCqFgpUKmncf8aqFm2+Q8QCWGW
         fr3Q==
X-Forwarded-Encrypted: i=1; AL+hErF5a+6bSibRPLE/PaiHk3CqWR6RvPIX05610QWj9wnpXveBITgSCacfThQSuph9r0BPUk/DAlJBhQ/7ug==@lists.linux.dev
X-Gm-Message-State: AB4q+uGLP77RdQ85PsvDHJe0hI1Gc4TOxRxNDTFBhkLZ+7g14cuc9yoK
	+KGXxYOKV7/t/LFpHrOYq6PCAX9e5RU071ummrO+WatTUvDJ0g9PCgHbMvEtInF6vQRsCg==
X-Gm-Gg: AZFdTZdVyrp0/4GA5W3HcFHFN8cx9NQCbrx22NeeHEyc4lw0mCPhvBwrV5y+dy4xGpG
	RUzB180yaUlDxJj4WUkDQUgh0OuWf6gXOC6mLAa2Qir+iw72KqVHpSDftlZybRK+/HqyTbqI0Se
	SxNYjt5Wq9ZmJwBl10P6Ap5vUNkW5ggO9ZP7LWzcwXH+CprHLaA+5QArZOoJdqnqPhD67ALZRXJ
	GdLNDzKhfBBv7IPd1P8mjSkm69fhhiTVStUHpKf3Sgn3Bu4aCu+13m5sdgf5C8G2eRh0SrrkyG+
	M0NpMiXpYyBhyV2hrp7hbu0++RpLXpvWvSqulJfD+zr+hEXJ3Y6uel55IGFc4frqt4tjlDUSB7A
	qHN8+7M6hiAf8tR82TrOSUoACvw5QOvycGwhnIICy6vplWMS4rl1RhwweCCWR/wYGagJg0gzCX0
	KcNkmgRqfRtM2gnhg3pHmwPXOMjTKqGt4pW0F0P4OP9qYTMgCT5MZYD9+rAZZGIoDIjxU50RUkR
	IAGQSkRhbhoHsz0V6Eu8PKWFmGryBkR7vJZJP239Es0FOzbFeAzL6mtBT1lENWo538WfjKQdg/E
	Kqt4yAJilXX5xZIXMPflw9p/hYd/fIce2cZn4LNG3KgmbPRNOabdemvoCzNe4M9+vfOjdv3hJBA
	jmX0q42pQKtTMxnTQBxFjBiR8W/5ufOurKUlqcQHoyDE5wwc1dhViM9XmB/wrIsCDecS3+cOanc
	SUCCDgAhabiWxknvxPZOnTKJKcLcICqZRKMQ==
X-Received: by 2002:a05:6000:4283:b0:4ef:dfb5:d641 with SMTP id ffacd0b85a97d-4effb79715emr3614933f8f.4.1797947824819;
        Tue, 22 Dec 2026 05:57:04 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm3112547f8f.55.2026.12.22.05.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:57:04 -0800 (PST)
Date: Tue, 22 Dec 2026 16:57:00 +0300
From: Dan Carpenter <error27@gmail.com>
To: Paul Kocialkowski <paulk@sys-base.io>
Cc: Lorenz Barta <lorenz.b.barta@gmail.com>, gregkh@linuxfoundation.org,
	jernej.skrabec@gmail.com, linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-sunxi@lists.linux.dev, mchehab@kernel.org, mripard@kernel.org,
	samuel@sholland.org, wens@kernel.org
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open
 parenthesis
Message-ID: <ayqBrJuBQRDeLm5u@stanley.mountain>
References: <ayp0xSla3hptcnmS@stanley.mountain>
 <20261222132249.54344-1-lorenz.b.barta@gmail.com>
 <ayp7tLLkgjOO_1Ai@collins>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayp7tLLkgjOO_1Ai@collins>

On Tue, Dec 22, 2026 at 02:31:32PM +0100, Paul Kocialkowski wrote:
> Hi,
> 
> Le Tue 22 Dec 26, 14:22, Lorenz Barta a écrit :
> > On Tue, Dec 22, 2026 at 04:01:57PM +0300, Dan Carpenter wrote:
> > > On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> > > > Align multi-line function call arguments with the opening parenthesis in
> > > > cedrus_device_run() to match the Linux kernel coding style. Some lines
> > > > exceed 100 columns due to long V4L2 control macro names.
> > >
> > > So, you're just exchanging one checkpatch warning for another...  The
> > > original was better.
> > 
> > Hi Dan,
> > 
> > Thanks for the review and the explanation. That makes sense — I will
> > drop this patch and avoid trading checkpatch warnings in the future.
> 
> Yes honestly this was done on purpose. The single-tab align is a lot
> more readable than parenthesis align.
> 

Of course kernel policy is aligned, but when you can't do that like
here, then I prefer two tabs.  That way it's aligned by itself instead
of with the surrounding code.  (But obviously I'm not going to get too
terribly bothered about it either way.  Just saying it because you
brought it up).

regards,
dan carpenter
