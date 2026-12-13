Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797157776;
	b=egTswr69FgDmojRPI2drRg5DtG8bMgPrH7PK9YtBGL40WImBqASS2/OPL3+BaYoonQB7
	 2syu/nKJBTFiehM5Nk5fDWhXXf6pYK8mmel8CeCdHtm6PoSHQgImq6msbvuaGQOy5XaI+
	 Ml8buxrN15urjdKJUtM0xAGUf50k0nNpugZw/T2TLSwBdTZ3ZiJPIpD2V6jBeSxzRgUGZ
	 PLGiROqJLuCgCgaCXL+3n3fTUeG2RZ/0L+crUprbnpUVofFKkPg20PkeZCHcLl1oImF5+
	 3o10VSpVXDGXVhJRUIGDV7uieLBwpnfhU4/3BnmB/66iMCsqdOREmCgZSU/F1SqNVng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=Ijq9Hfx3pSxLzPcyTd778PL1nbcseC1p5tSzajLr1Ms=;
	b=4Q57oFXzTNP0fAAjk2t68UhXdcpgciktP2I/thy1mNm581E13IPo9a8M0TFxRcIiVNAR
	 5i8aIFkMllY+I/Y6g/xixjKDvugwK6u53eHesooRk1j4vvqMrnWi2F3s0BmUGJ/f7wk1a
	 ZAuy+2T16Pe97mZqqSO3llDxVdZVaYwv8Clumm8YKcwv6/ow3IcAfazY0ZeLzo7AZIc2R
	 C40D+iehb1KHfEMHh6I8WktCetVYWkW8WBVa9CI+979vxd9O5WFvqk8ppxG5oRKc34ijD
	 4xWh8AzClVJjfOkTZzNGSSkWWODgLcIZvjYEjbBvs/A6d1zsuUlxI/RGqFmg9vtD7cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQ0LOyLd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4A7606A31D
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 10:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F4A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQ0LOyLd
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93a40a9a01aso246805685a.0
        for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 02:29:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797157775; cv=none;
        d=google.com; s=arc-20260327;
        b=JbCwqLg4z6WvY/CvHkLH91Hvi09g70DDbJ+gIFYFaODjQLiPiSQhBQj8LLDbym0eb2
         1s0wuIeOJui6wpGTCrTHiusJS4vgqZqvn58W+6ER27AwzTx8T7vdnNjWmBrmT2X4rIrh
         Oyf88AGjrwMmF7ofNwKBWiaCFSp6vy2Peh5sBt9NPCoUSWH7pqWSOPCKK7lgKQ/wYgl1
         t7n1hMZXECB8TUtXuuXuOArn8oE1gyQYK6R+x2t5ipTTH4VXWfwqksL4pcZniC5w6MSr
         2CkwJMOZb61EpoOjZ+RoSNxQmUL30TS0ByQHbg/K8SncTQRQJePKiPQRW0OJUjgDTBQy
         Qpbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Ijq9Hfx3pSxLzPcyTd778PL1nbcseC1p5tSzajLr1Ms=;
        fh=tTko2b7LahzhZXvvjoa8ahZMxoSY8UZff4rmVu3r0z4=;
        b=kbltky5oDYMyJS+7bYmB2+BL5fAYIp9RQkJEavUiAciUURnfV2N5iV4cGKHN4OFgT0
         82CwZhwEu0nerWykB9eFzGDcIf0BdiKUb1ghLQjL7/SOgd764xGcY0f3Xl8qKfGmsOsR
         4WGcaPfSk33B7oEdmQQWly01pfNDw18LCbxkB2yMKOIdWaQMvCB7N5jWxz8xGIPTTRFw
         sqwNIlS3eurL2n5PvjGFEFxxloTGnDBa+EKzpJkxMwrp8sQysPtqxZuC8ELIUM2ov2hE
         xP3d3spfIxu7bvXdocFRNn7tYPYRTt3Gyct9vEQNUPcsGL24a9ITSAeK+po1JWD+vrGH
         iwiw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797157775; x=1797762575; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Ijq9Hfx3pSxLzPcyTd778PL1nbcseC1p5tSzajLr1Ms=;
        b=vQ0LOyLdU0tnyxq680a5b9QOnsx65YZzC78BMdQXWTBePS8itmbft1n2ojPugKV2LN
         oFZxVNcAxr7vlKkriqnbrbnhhB7Lk3yS+LP5CHJx7w3+fNXvODau4PcGVvFFrPaQ7hDW
         khY6ZJfm9+ADiuwxfnE2lN2LBVWktQj+vahamFNf+rpBFtFzxarzwpeKPQBYTrIJhlWE
         XX0g+q40hu8DGPx/FnRBR72WzOARNkObRbe3FNact3IfB3KfggW9GdxBjmS3mdoHwG+7
         t5pV41kqaQUncU7EoBrE8aJOZKBhDn9MwjTZmSFjA8YlXkvH7NwQ3HJeWBM3svUd4DpW
         Vklg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157775; x=1797762575;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ijq9Hfx3pSxLzPcyTd778PL1nbcseC1p5tSzajLr1Ms=;
        b=rx62drrTnjtqPcBXuZTZY59kbDiHlUjTJPRREeRvxlzXV1fPtPH9ifbGmyD//MBQk+
         tANbYO7NsdB+BnGBaJImTjnVadhnpYrjMCDeu3w+Ho1q5vC/bh8WKbUlhzdg6os83z65
         fGu+AjYKMZSyKcAVdxsFQd2NvcjvIQ2BjkVBbqIvoDE9lP8kW4cZPlvHJn7evq93SSnZ
         KtjctgeKgMFZGvsFFOTtHqAiKe8k1U36nVbydgkE4LpgEkGBak15IpQCwb4Y4YU9cjOp
         RkHDKGDNvrvP0tN+15eGHrr2dbyjJ1tWsCXIZKTyB8fArDwOm3D8P2qPeRI53FMqwmw2
         uG2g==
X-Gm-Message-State: AB4q+uE2wegipFVr+gJqoMMeHLZkUoGzNVea0qcFrzQiyQqEzWapGsPN
	6ScChobfqLhCHu6FEb+a9ZYExskcNwPO4BEOxX0XL5qO6E0AEC8ktlUFBMYntbcZ0j5Y0J2RXd6
	yvq/TMMqQsTb+satKjqCDGg8WNDIKWj5CrKB8XslmjAWQ7/N9BQ==
X-Gm-Gg: AZFdTZcSjLDWwUabBVVVzPqO3Q+73vmWetSLRk30rlq/RL1vhXC02bxNHY18vCgvIYi
	KFgsyH1GdYXN+zp+HUNNjZJGbtgNLG5LSxB2SZvmRHmN8axZReIPLq1sHPqg1ZASY0s9TbM9PI/
	L51isWWYkgz80fluPpuylhg1MuATmULOTSbgwJVgR+E3VHL86s2ljC4WelnlEhHFpzjdgrMY2vd
	LibgyIHtt62zHkBLAyRD2/TspHQbWf8eQQc+4eXb9TmoDbTqoTYGzfjmvtN7TdZD/RQoFtu/nL9
	OuWmDgcbqVa8wvK5ShhiXKwNdusO+NmnRK/GCm8ulPScgFCJvcNaGVG+FDVl9Iq9hLZbIFadok0
	iaidMY+zV831kvPb3G21oxWcNR/IArL4wyDoMbA==
X-Received: by 2002:a05:6214:21c1:b0:923:e159:5de0 with SMTP id
 6a1803df08f44-923f3da4c6emr74596726d6.6.1797157775117; Sun, 13 Dec 2026
 02:29:35 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Saam Shahrouzi <saam.shahrouzi@gmail.com>
Date: Sun, 13 Dec 2026 13:59:24 +0330
X-Gm-Features: Aa3M54pmGaQKz-mHiRfPzY11Qjzl5AG9UzU1GWiWhtxLQmxZSa7p-qYn84Y8zwI
Message-ID: <CA+N6nH2bf8sMb7hn9iv0yuCw-FfcyyBbep4BHtC=hso4QkodgQ@mail.gmail.com>
Subject: Allwinner T507 User Manual
To: linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

hello all

does anyone have or know where to find the Allwinner T5 Series User
Manual? the linux-sunxi download server appears to be down so any
alternative (or even better, the copy itself) would be greatly
appreciated.

thanks,
saam
