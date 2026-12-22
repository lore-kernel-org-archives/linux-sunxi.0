Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945775;
	b=oeS0OwLbNkw6alQCqwXsE2QxiiWa0rHiRaem0rrPjoCLraYXV583zOp+tPLOiRuB91P6
	 TZoZNP5Q4IkPdyjY1QO7ZIyign7YIiE6mhYm8xO1OZMuaUt/jBXeLlLEvLZSQXKRwMJv/
	 9WpxhmmPDWCksga76svxTmC1l3Od10cw1OWejqZx6YRQAPkIFTyXjWOJdGg4N87//CAjW
	 02kSG0ERaBfWxQ5fMgbcyzYyat/XEreqMqHcOr9X7hcsOs9p2mq2N7QOnQFe8BO48PZQX
	 POoIIkScqF8L8mb5MMcM6fRXdD+7gspG8OLb6DyB0SWeHvCuVUVb7UqVucsxBEBDOuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=L0P7ORqZNBHQqZ0HChTo5hTL0guWcumPuKNzUlGTKYM=;
	b=X9tZp7a/HkxXyRKPRMoldWmek2WGZIzck53Tus/A7xvnsNTBJmVoR0Cmej4htZ8oOZ/E
	 ub8wmipje1qbQ2t4GWuEFA5pYMgo/6CLYQ6nrqtIFi4vA4lRt9aZHxODGN5+JfIFO2/IS
	 PR1wcSM+kk7LrF9HPKkx1u9K7rAPN9/y+j0iJryo8zjcEH2HMUbDY8NtXegrprL5g2T6d
	 zWWeTmN1+HYrn+84DC/cjuRJM1YtqKwKUuzaJ9WajJmhErUZkri0ZLCBnhb9f+MLL7cQ2
	 5Nsw9JVIWldfDoc5BEw+wIoWYNmkm8X+CZ/H+Z/yC0vOkbykdIS4rhbts4EoZnCH0GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ew1ZulD8;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3FB606A336
	for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 13:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD3FB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ew1ZulD8
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso7839435e9.3
        for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 05:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945773; x=1798550573; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L0P7ORqZNBHQqZ0HChTo5hTL0guWcumPuKNzUlGTKYM=;
        b=Ew1ZulD8bFftkxKFLOHo7d+zDOShshiDyujjO46aFBjXV+78kaWiQ2PvOU2MpyHgNy
         MoF11lRwi3fP9zxj5nF6NBr9GlPqcruusyXCYVgxtEVr9yaCYeiqjdErF2QpTJKQBymY
         Ux/LHDotu9JD6deEu6CtncAGfIsQKnMkI35fwCfOdHAzNQCIa3aFMMbJQdUYPhxQ5Q0t
         OYu1Q2o/B0ALrlGsZifJdkNCq5xAu6PKSc4ZIcm+spyXS+s917o2ZsF/8yfEQ+QbIIHZ
         k/JIKXHI7s9sPimFiTjsQpOoMTyoGLJg+vtwpzojJ6Xoci8vuc/wYcPAMHnZ9uwdtINY
         Tztg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945773; x=1798550573;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L0P7ORqZNBHQqZ0HChTo5hTL0guWcumPuKNzUlGTKYM=;
        b=1/59m/T0SgWFvQqUVccQk7vw+EkIiHdgCqME1ig1RMRv8vExg9XeQ9aB1FSyBzHMxT
         lFTbE/oAlqmSFuWhb/l5IDxJLmSdAdW7PLvEVTQEjjX42e0xlazHaQK4xcJHcTrYM6jm
         Jn16ORWVTYwzKDsuWF3COHjNBuG2F1UpqQpPaQAcVA/Y/5DNX6FP2A+eeB31grxJ9H36
         jcv1jH3I338OHbTD03qhYRBiCLCxmXkMbtMfezOTdlh06KUk3pGph+2NA6fTm52/7sys
         4R5E9DPr9upPjf0ifpZ5RGl1lHRiyeHVTjWeSW3+66JeKzifXE+9d8rScf9j6LETnV1Z
         poTQ==
X-Forwarded-Encrypted: i=1; AL+hErH6/6Ph3W7SzNt/Dpj04QTHPDLZmbhedgxJN6bSFH2LLMlFks2bRtKwN5K74YhaYBmgSVx5YEiYiii7VA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGg3wcQ12EA/Ud3wQcQT96Ndh+G10+zTYt6ZfBu2fTAKiS7JsnP
	5pCSu5gaUJ0vjYFzLkP0IcZR6MwTMZKeOkYvlrqZ4aVzoDe9HPmBxUsz
X-Gm-Gg: AZFdTZdoUXL0TrwjAJzy2AaXyyOiwtl5ZEs7hcq528px3wWTQWTgSWpPGGpU9edaPTO
	S4MwxHiUWPKz1GdNjww2TEM2bOVyglKFscPJ10c+K2N3ouHTu/pqdIxpoQpdwcj+TSCbo6lCPDJ
	M2R6P4XXhig7RQSr5IfOyArzZknft+b0KX/dZV+zque8DPZH3Tcl2p9RL/u7VoDv/kXm9FVTBSH
	dwjPRlceByNiWn4fi1VkQeTu/PpI9vzHsBLJyqc/SyV4cjzaQz7knKDLGI5c2T2XLu0bTuDVMNa
	iaQYmjbXLGyBBeRcCcOgNZMKTsXlhvMOW+zDlOF7wHTagcw/7heidssiizqtIFy/xxIpBCaYMWm
	52NCXRGVlQ5hewTJMCUulZ1AI4BF9blkDBTepAW/A3yh0kmAPGj/vYVIgOsV01TK05rIpTG+58v
	l6LUqMykqAbFILrmku1mdivVwB4rQP3H0ILGOwmTO6hIo9/LXvWV49kd/gX+G1DpNCUMTztjTT0
	48Zt5paJkYAYhLMzE5NNsNZoCJvAlwXHXQJ4IxtlyKz+ZfB65pU6CM0VgMndFIPzUYkWh0dIbT5
	4pOYstCbpsEMnSf0qRZXhgsvNTY1h6HnRqrg3PhdbC2a5BgLhBxRNqLPyTzWhaVhdp7MpKk0E+U
	yX5lK6c4B+7qox5AZCfRQ1MGsAVsWogM7eg==
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdcf8bd431mr33852955e9.9.1797945773013;
        Tue, 22 Dec 2026 05:22:53 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm270141115e9.15.2026.12.22.05.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:22:52 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: error27@gmail.com
Cc: gregkh@linuxfoundation.org,
	jernej.skrabec@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-sunxi@lists.linux.dev,
	mchehab@kernel.org,
	mripard@kernel.org,
	paulk@sys-base.io,
	samuel@sholland.org,
	wens@kernel.org
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open parenthesis
Date: Tue, 22 Dec 2026 14:22:43 +0100
Message-ID: <20261222132249.54344-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayp0xSla3hptcnmS@stanley.mountain>
References: <ayp0xSla3hptcnmS@stanley.mountain>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 22, 2026 at 04:01:57PM +0300, Dan Carpenter wrote:
> On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> > Align multi-line function call arguments with the opening parenthesis in
> > cedrus_device_run() to match the Linux kernel coding style. Some lines
> > exceed 100 columns due to long V4L2 control macro names.
>
> So, you're just exchanging one checkpatch warning for another...  The
> original was better.

Hi Dan,

Thanks for the review and the explanation. That makes sense — I will
drop this patch and avoid trading checkpatch warnings in the future.

Best regards,
Lorenz
