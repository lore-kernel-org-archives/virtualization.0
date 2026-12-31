Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741207;
	b=k2KH+nizUcXY2hViOAvmsiHdGJbrq0S56gynutpf5mV1LQkd74X2tSUOz7Ch9F8Re5Dc
	 aHrjBGJMw70+ZfCaCMq+/Exv3TgVWqkdFOkA+XOoh5YtBxa7R0qhivNCJAp02TYMLQFM6
	 VXxu/+4d/xMxyAokYitXyHYsMVt8/+clDXXeIesK/TgJ6mNfae9MkXGeZ+ia+v3tccJ/9
	 36J2zWtmy1Fs9k8+Uz/VjzA+Kp3NNwDpB2wSfDHopmgwOZwcjpKKXj4WinR/OnlLJFkDt
	 8CeMf+JFCEKvlraqUCvDnRsbAh9bfL8WkJ6HfSKdZ5QE8jN+sycFjE56w0Og6L6F3UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741207;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cYWrUXqohiVGt8if1y/GIUOtST911KZxezusBtt1RDA=;
	b=aFM3w+QAT8FkOgP146IwsN/CiboZkqEZU6/FRaNDCNMaooUQbHMmzRbLmiLXctheeaQT
	 J7TQCdRxg/+keGKRletO+fBQ3FYHYRJVSHVR1GbYfoQ+1ltADzuqeOa2PxH7z6+//tz1u
	 9EQ+qk+oGsbCVqQ/hJrNQ9vpEY+Hu55X1GvINgPprf1lsiG31zObRed5OwzvAv1cuorGQ
	 QYg0C8jdzQgrShmZbWbKTrjdLAYKJ3+FrZbKnePaMlOY5z1vWujj0O0SxZWUzfNT+w0wn
	 B7rtWM/xYCyMYTsS4lGzapSDeQG+bp1bOCw2KHWqM5SH10PTctiau5flXySiLsAy2CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnY+Guwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE64D606A31F;
	Thu, 31 Dec 2026 18:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnY+Guwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552FE1F000CA;
	Thu, 31 Dec 2026 18:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798741206;
	bh=cYWrUXqohiVGt8if1y/GIUOtST911KZxezusBtt1RDA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YnY+GuwvAromXOWXseE2YzexIJc3dv0VaCbB5IteoOxBNN8LwGj3/tASgj6apxeh4
	 54yFH8/XzRRoA5l3d6U3OK3b4q+rHgGhej2DFjtIqU29tTzSnBQ7N0qpFvMCbmJ/CD
	 E9dda/6hhaunpUB/ZaZB4Zm9KvzJaH/LXeDeqf1OniXJu80UP5bGSRSEOnSXOgoavu
	 Rnp4TVkpmN8icQWRKRzBKW8jMoMculTV8SNIgpAabD61B9eA56odUUPGMjMxdWgYg1
	 tRKA4isIoj1rb2+ahEVYgZTJziUarKdZJq0gv3a7/rm+RpgBfqqNMVH+Pl8UNgqbju
	 UACjDbPPikbrg==
Date: Thu, 31 Dec 2026 10:20:05 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "Jiaming Fan" <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Jason Wang"
 <jasowangio@gmail.com>, "Eugenio =?UTF-8?B?UMOpcmV6?="
 <eperezma@redhat.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>, <virtualization@lists.linux.dev>
Subject: Re: [PATCH net v3] virtio_net: fix teardown and queue access after
 a failed restore
Message-ID: <20261231102005.6b87517b@kernel.org>
In-Reply-To: <OS3PR01MB1025181BFDD3132A36DE0D733E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <OS3PR01MB1025190F862B9F9BF43E20297E723A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
	<20261230121632.6bdd9c58@kernel.org>
	<OS3PR01MB1025181BFDD3132A36DE0D733E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 31 Dec 2026 14:56:05 +0000 Jiaming Fan wrote:
> So, what do you think, Jakub?

What's your role in this equation if I'm doing the thinking and LLM is
writing the code?

My intuition is that taking the device fully down is the best option.
Network Manager or systemd is more likely to bring it back up from
fully closed than correctly guess from no carrier that reset is needed.
