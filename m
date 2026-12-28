Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478280;
	b=sLdBfT/jUiP9XAGESnNB3ZXSDOkYp5N8smDb++PYMnVm7DlbFq1zWjf0ha4efu1JUi2q
	 5mfvrl0BTOJCOvwEc4jYjpuueH9pzhoQDWf55kSC/V7fnB++6mr4zMBRgENPdeEwitWU7
	 QvnVTO6kI4FKwIjDPtBlacgKnQSxqNFgu84F/WoqWOq2OtZPAKXbtZAU4TX0BJhphMHro
	 NT7uCZamHVy5EfAmKTvv5QJ/XzbBM7uKOuEIcxkAMTPdPypZobJn42aXlzOclbBIxIHvp
	 G/YipSUT8b0cdQNQVo9hM0jCyRfltfNDVOJLbgHIl7zY5uwOeESbdPZbzXiNuacX38Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478280;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=RERVeDxG05QGdxm52o1kq3fr7Dq/4R67c8rpWz98hO8=;
	b=cKRtNUvJBphK9JfL0/YmGCWcWV8/LRgML6+FxQ1Z2kwBt/zTSHBoa9NBmf2+gfXuX4WL
	 tHwFIQ1Fmn0cTvDsp7h0kSV7XTdrD5+TY5qd7M8CJW/X8NPj9J/3eFRbui6nBt/1ASWMW
	 AXNj74YJriDCHxL/ZSIVThvUpWSftE/dpn2PmIBUv5C2mS+KMf+YYcDQEyiBEGUjoTGMZ
	 1y0IPiw+wAPuFzgZuoCx1KdUqElD11FziEd1v2u5DxLlzjL+zhamdp2+mM8nofgr940Ci
	 2gtivgP5Y0lr/sVRh5UriW0pq17emQmQWQ3QGjR6p/DKRx2FoiXfOCb0kYqDi0OkkMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=vI+56m6k;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61290606A31F
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 17:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61290606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=vI+56m6k
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9B0C8178042;
	Mon, 28 Dec 2026 18:17:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798478266; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=RERVeDxG05QGdxm52o1kq3fr7Dq/4R67c8rpWz98hO8=;
	b=vI+56m6ktegBQbl20M1M/fj0xJOtAxYZkT17DcKrhHui7bfbqmQecy2BQ806leJ7aO01Lf
	afVg76gj4OBGWV+XvqtNWzt9NmJPead1ALlQvASVu1zVtzk+LI9uKhRmldTQgmgeULj2gi
	stUdyVCFi+UEotwFU/WF5T5Czbv9j1eumLeKlJ0mYvwtQKzIwAwt2jIWHR92JauUsVQy13
	msTf2E/kwGbv5bp50jTOXjWmgwBQJ2sp2ninxL1dN683hjtdJx9i4JdRBe6bPNElv1Eu5B
	LuX4/24t0JHUwOBjoPNVqIkTGKnki2yzrgvasOoAG5H15mcbxNzX3beGD5VJVA==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Marc Taylor <marctaylor700@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset controller can be made
Date: Mon, 28 Dec 2026 18:17:40 +0100
Message-ID: <20261228171740.1393396-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com>
References: <20261226014629.440806-1-leow149@lucidmail.xyz> <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Marc,

thanks for the offer! I have withdrawn this patch, though: the problem is
already fixed in the reset core by commit 586a87701101 ("reset: core:
honour optional resets when the GPIO fallback returns -ENOENT"), which is
in v7.4.

If you have time, it would still be good to know whether Wi-Fi probes on
your RG35XX Plus with plain v7.4, without my patch.

Leonard
