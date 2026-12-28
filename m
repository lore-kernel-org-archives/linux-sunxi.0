Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450900;
	b=Jc8mmtZEX3HtFBuqIug60EFloSNW/q9O4wnGTF5fkX7XVg0xG/YYcy95nHRZBBDOR2wh
	 5yPwcMKurDlYaRnrx7N9lKdlRB9MwQpDWv5IIW7vwiMnsUUoe2+XYMnA8Nt6eIgJ9B9t3
	 PB9mDMpZ/BAJJdGq8CUOSzyP8BsdRRD8oHl+NKyvbSbCxlnLFr3ZgFsituYl11moSBZln
	 JxuRYjTZA5tm5cEsW2TBFZU9gDBCrjdC8QMGnisnQ/AqxEnPNY13EzDypaO6dcnNei3gv
	 5CQs2kC6Wbsbmh9I6WMtkPLLIlbpLTu4vgICxqvnN2Fc3AvRjqvuJFr8n3UOZhRaYiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UJw2Mr8MBDuKvOt7dmv+Ee6dumf5k0HUx5bB0i4XK8I=;
	b=Lvmx/DP0bw6i2fmv+S/swLiHqDf7GsTWAv+veya8cunGOrjAFfJ8JIcRnXK5REk+vHxc
	 G4Cd2p8gayj8dWBTxZkJROtPPMrWdd8qzXXpEyShcpkgXAD5uvqHwZYunJA08iKhgRyqr
	 eSR6n73WaF4j2qCnjVm5muQsj+KQvUBFw3IvfOVhj6wtTjzHMyqfuZwy/7MwL9PaPtDb9
	 MkIvmj0uzkxUP6qeUqYp5WvS7YF/tyW0d5rpJ2RFKI6oQ9RDGbCNkbe1dqAHi0cMcEu9C
	 LR3R9wOgdAzi+zjfIEgYoKPuwAy7JL9uO8+1DktyiizopJz1zsS+WTT336Wwd4Rz4Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eKauHngI;
	arc=none smtp.remote-ip=74.125.225.139
Received: from mail-wm2-f11.google.com (mail-wm2-f11.google.com [74.125.225.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79637606A31F
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 09:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79637606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eKauHngI
Received: by mail-wm2-f11.google.com with SMTP id 5b1f17b1804b1-4bf3a95d8b3so664175e9.0
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 01:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450899; x=1799055699; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UJw2Mr8MBDuKvOt7dmv+Ee6dumf5k0HUx5bB0i4XK8I=;
        b=eKauHngIjpLK/Gx8E+y+cyeNliCQb3H1Ov9h9F0V/mKTfa2QYXhf5k/Cz8G+8u5a+o
         Z60m0IjWB13oSHB/VS90QsGM6m9CkDbD8uDqQxF1EMvStLJCzOt8kKIZBqbGm28sshW9
         dy97IvS+CX15eezbz1+cSbPhjX5anTM92lVBYLmlIvRyHcYkUY3wraymLjYCZrDryh1A
         /0tkZWt6jtwEOOlrR3Gv+Oa5LnpaK/41z4TYMxI6l0uuBMsjb5q/ngbG9CzKV4h7D1SG
         HS99stM3lhRAyhzfXZ6mF5F1aajAv/MIva0alWt2U5V2mJEiiLbNSRBBdwxZ3ipvITk7
         xXKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450899; x=1799055699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UJw2Mr8MBDuKvOt7dmv+Ee6dumf5k0HUx5bB0i4XK8I=;
        b=sm6xGdIX9++/PiXmXtouk1KNKT5sI+wyuWB+0KXMZyKkev05j4kyo3Z8zlRgDSH8pM
         wsAQ9Df1PVrfWg5cDok/5tmluRt9lTZFaAaqfr2iYAZhfjWS7mGzIX4rmdC17XqpKGBt
         ipzalGiwFKqTRNdu+2IjktIHix98Mf8v13CrGPr84ssIkxcw7XkyDNTp3MXL5YI/q3l3
         AwlVDAlOUc+kLGCj1SJ9b6rOBwLCiDUVjXHHydeXXVJ7dHuC2t6xqtl/NAhp/m9JhLZz
         5VVkBfS2gI//9ILVerFXhhIZWMtbkbUCwntJ9Sq6iA9RLVFnc/NEnSl8JrfWhFPn9oma
         PkFQ==
X-Forwarded-Encrypted: i=1; AL+hErG3U3RWAsvy6Txnn7m1pICjBopApf4s2Ccg9RUwXYx7dA+fx/f4t9wS6tvCpK0i0CQNrYVd1ycGyCR1jQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH3KpKqzmynrgPVXgr7daREykRADbRfxlJrIgdf3jumVjE+Mh5G
	UQON6WccIhkiDjGK8KcTt48A9NEr6mj2wquy9OwJLPXmWXpw93Zc4CXS3ecwE/QO90AUFA==
X-Gm-Gg: AZFdTZeVYPo7vyshiKG7VAt6YJ+znnWDF1bOF22b5QTEBpf0Mi1NmKqPbnu41/zYksl
	5wNK6iJQbMFXbOkviFZmQi1AJi1Rtbg2l/BXMSAkRONCcmAUFmgsnUMszSDc7b7PzYi7/2g6W/S
	0msXJjcFgFzxD1RA0yxmjH+Ux8aIK7FWdUa257Gw5D9dottHOh14/UbOr/+LhFuzxm4v1jw4zO2
	7opW0cjLlQizJAOAmaNh/ghN96w3BToSrXWt7T5egtv0DkOKjDT6xxZsRraEGY2TYc7Unke1qL0
	WL+oazsMDRFgYP8sLpgiylG314McB7Tvd7uP5xka0w2S8lSIRak36gYohcjd8GhpAcap//ywp3x
	kd7/dJ4sxKxR6ddI4wObpJufzp6ZEL2nvTAguQYBvoheDtq8dgPn6VW8BFA0rTjOgZdKGYa0gXv
	wD556rv/VYf5Y+EmIDoHbhEut+lW0xZkLJ0uPI1IzGhMyI3Lof3D1rc+usk0jQOnk1qfyNnF23r
	+NOnlJt3aXbeoA+F5jqzDtdqaxfUjCrMwSxnZsoYT4mvl7nggTZYR2gc4t65GG5UosvehOrymR8
	dJxyzJI8cSTYrd5xpe/ZhjAi14/pOtb+FuiKO7KwyLGwlDDI1WIYWAiWqmWNBom+Tgr8vpMzepH
	BoWvS+s00w9V8vFPT41T74pmi4xt97Cb+lGBkDyDqY01fmwqqRercDQ==
X-Received: by 2002:a05:600d:82e6:b0:4bd:c422:c8aa with SMTP id 5b1f17b1804b1-4bdcf8bea79mr278870325e9.31.1798450898542;
        Mon, 28 Dec 2026 01:41:38 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm472044075e9.3.2026.12.28.01.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:41:38 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: vinicius.eduardo.pedrosa@gmail.com
Cc: andre.przywara@arm.com,
	linux-sunxi@lists.linux.dev
Subject: Re: A733 CPU CCU: one clock per CPU domain?
Date: Mon, 28 Dec 2026 11:41:36 +0200
Message-ID: <20261228094136.3743207-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205145853.1650883-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261205145853.1650883-1-vinicius.eduardo.pedrosa@gmail.com>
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

On Sat, 5 Dec 2026, Vinicius Pedrosa wrote:
> Before I go further with the driver: does a single clock per CPU
> domain make sense to you for the A733, or would you keep the PLL,
> divider and mux separate?

Hi Vinicius,

I'd keep the mux separate. I have it like that in my own tree on an
Orange Pi 4 Pro, with P as part of the PLL clock, and it's fine up to
1992 MHz on the A76s.

Just switch the mux to the 26 MHz osc while you change the PLL. I didn't
at first and the board hung, because P changes before the new N kicks in.

boot0 leaves the PLLs on here though, so no idea about starting with
them off.

I can test it when you post it.

Alexander
