Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934857;
	b=nEzd4X4I5Jo+QAi8S19a2Y1NBDeH7kSFdD2IWKzZSd5yZOfPG0J6AjuDymWqgsEoVIIT
	 SSVkqD7ed65EG06nhooHePJb4t3K46H/1yBnMQ9UGCMU6/TPc2VMmwXxTNXs/GPzpgdJj
	 6i4SiMn+H7NVes6OcnfborUJLfjsyIT5HVOOCIJgH8sffZYWLchrSeOeWMdf8l71nbsqg
	 50zyQtCGjg3bNiRXM586mrRhTWnMgK5lPTAlpPL4WRY5onQb9IYk9fhQna2SnUIADPQ1X
	 vPXwWt3PgRCwsVIzAU8Ev2yOf5YU0omhA5dv0oFdR9aT1Qyy+soo+wSPCSkU5hz3IQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934857;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l/sbcwMrg8nAzcAKI+VENYHOz52dOCwOIJEZ4y2eZpI=;
	b=kXFyN0hp+K9zkz3e5BuQVFGL1iUPyxwv/0Y6BQYOawplQuby0Vm1u/vrtVOc/zRL0v8H
	 wSkbSlZKs/YbejfDUtaTrPDpS7tXoiqFugb8I+T3CjyOOMSzjakGQOuesvNsIHVynVlqI
	 om5p1SbCvkataE7mZiltn/ioShZD1dLzUnDRAniHWCwfH/w5U4buru0vq/C5EWK5fKA5S
	 1v5tH6j3sI4nmyWUl3zBxiBC2mRD3G0UsWK8RgCnu8j1qR/ABdu6+xt84TeSLqlXLmu8u
	 4NbHYtlRCPoFMEFANgzUEW8eGkrk3n+/mwLNx8Z8FpNwE3H2QWGLmxWeOC9rLJK1HJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CED5606A31A
	for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 10:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CED5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xfvH7-000000005LP-3tTd;
	Tue, 22 Dec 2026 10:20:52 +0000
Date: Tue, 22 Dec 2026 10:20:46 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Yang Siyuan <hsyysy@163.com>, Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] watchdog: sunxi_wdt: stop the watchdog across system
 suspend
Message-ID: <179793472232.162685.10946289177337190571@makrotopia.org>
References: <ece4aa08-fb86-4f76-b4b8-a9351a71df14@roeck-us.net>
 <20261118005048.385059-1-hsyysy@163.com>
 <164e54ff-8a1f-4841-92eb-7fe1b7815a64@roeck-us.net>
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
In-Reply-To: <164e54ff-8a1f-4841-92eb-7fe1b7815a64@roeck-us.net>

On Tue, Nov 17, 2026 at 08:24:27PM -0800, Guenter Roeck wrote:
> Applied.

Could this be marked for stable?

Any s2idle suspend longer than the 16s timeout ends in a watchdog
reset on effected platforms; with this patch on 6.18.y, suspends
survive normally, and it applies cleanly to 6.18.y and 6.12.y.
