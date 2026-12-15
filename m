Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331577;
	b=R69lxrjJejMhoMxZ5ZhG+AGh/p1mFqvlC/Z7hd0Rt0Fn4j19Z7t9mf0Y48biJ2yvHhXr
	 BZRoxxYC9IENHtQ2pC8p6uUTUxdjdiaEHWJevdK9IHCvlZ/PFEE6KsgjFGlCZderCzato
	 RiWXYuwXryj8wutOoHs89Xk0R35S0uIC7OnPdJK68p22O6UsY9hX80O96NHV3fbhrk8u7
	 oi9+GmloAsyAIMZGxt+G0KCgR/m8hS7k24BZISH3NvAA9+JWOvQjRWGO3/IS4mtRS9oSj
	 hWD1Pzi2bmiiyF2bL1gdQmPhFKDPzR/e6uRAELY2BM5T+v4viiNZqNDmOQokKZi3ZBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331577;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iFEOx9E4jJgPCQFiO1nWV+n8vwONLZFVUMMuWRkkBNM=;
	b=vssmwehmIN2n+WTkmI+BXWNZ6f7lncWyS88SbIY5z0466dTqwa673gbvYrz7yxdm6MT8
	 IA6+PAzuhxyOj22Lpei9TpNRWpf6Gz6QL1GjsvyHItDQQa3Fz1t0DAWS1fZ3RLbwJfENh
	 l6uzUlUTgG8QDb0wdfU2+XczAf4TMwb49HqwO2Nz5xTqSRZzyQJMBaL1G+SgvOaoKmkeV
	 Nth0G96+eukkIFgNtFxupaQaPX7Ujb+LsH2uFkCeO+q1/P0cRnqPM05RrJGHfXK/uEIhU
	 10fFXv1Lpdjn4lVG2YJtiSU3w25FkvbAuC4BbwTFhtlRdkA6052FIHTRStfFTqf7RAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pP60tfWO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86A7606A331;
	Tue, 15 Dec 2026 10:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pP60tfWO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E83E21F0156A;
	Tue, 15 Dec 2026 10:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797331576;
	bh=iFEOx9E4jJgPCQFiO1nWV+n8vwONLZFVUMMuWRkkBNM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=pP60tfWOL5oIArFjGquREL2nMtZJyd0QanZvWLwUcHKxonhrsxaMLU3vOcul56W8M
	 5SuwE5e9x8pu+mGS0AiMMfjVF0av86CVm+lQjXYehbw1TNlHU+xdW3yclYwd7E+eSh
	 o59T/+TdygmMuDU9dpm3xWMkhQuGtLpIZVn9ozsc=
Date: Tue, 15 Dec 2026 11:43:45 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Amit Shah <amit@kernel.org>,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] virtio_console: treat the ports as unplugged after a
 failed restore
Message-ID: <2026121522-aware-sizable-c1e2@gregkh>
References: <2026121512-guiding-reversing-07cc@gregkh>
 <20261215102303.1039-1-zhaimingbing@cmss.chinamobile.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215102303.1039-1-zhaimingbing@cmss.chinamobile.com>

On Tue, Dec 15, 2026 at 06:23:03PM +0800, Mingbing Zhai wrote:
> The splice check was a fast-path bail for the persistent unplugged
> state; the authoritative gate is under port->outvq_lock in
> __send_to_port().  The truncated subject was my send-side bug, sorry.
> 
> 

There is no context here at all, please do not let LLMs send email to
people, otherwise those people will just delete the message.
