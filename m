Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498611;
	b=zCEvoo/f+OP5cGEgZ4kt9fKR2fMY5k6NWdf19AAQTajbJ+yHBW/Wa/2hhKstcMc2Bnsd
	 QdD2PaFDKg56vFrJSmiAaNMbqC2fJ/IJoFvUNSH7RoiUEvYNgNwf5w9sFej3IgSyNPJXO
	 wDjVKF9uZZCqszS0ljmcC72iuuEPzZDHD8IeOaJZFMjrWKouaitASU2nGqQxvYwqxHoji
	 kco4wEPci9n8yR9oO4/Lt3pRQxcE5L426jWpfLBToIVW6I9BLxyDucNwHUH5a53xh0L1F
	 VvXX04hp8X+DPhnmUbUMVoysmL34NRqiUOAn3+Orc44NXBKs5vXr77F0HZ4atR/Brmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498611;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=18M6TwfhgOeWE3CbrGOsza5PWZ4DxmJdBPY7HOBkcEk=;
	b=quveZjvRlQwAOX+rzVLwsw8wpLaWBwbQY7uaUK1daPEe4ef+kMW9Q539THM6jyk3z63l
	 ESrNZcrJof1l1rIDKOIUFLM1+6Cn3uhsDLTxiF8MPIipMexS+V6rPlNXUcz+refW0FcaM
	 feHdtsKKGfRLz5yRByGMDXizj6B50wH2Z6gQ5BVgxUq2jz9duwf/oVfGe6+ECj1TG6zC9
	 FgR5G/R0BlE2w4TMY7u3igg8FqK+G7bXwe/+kumI98m8CxTAqNlo0Eebjo771aB35ZJ8G
	 N8KBojSWH0jucga64IovG1tgjgGUEygWeWMJUdILjim2TIQe/dejJIm+66MUwEt+xAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxJ2LhHl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD3A606A31F;
	Mon, 28 Dec 2026 22:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxJ2LhHl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076F61F000D9;
	Mon, 28 Dec 2026 22:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798498611;
	bh=18M6TwfhgOeWE3CbrGOsza5PWZ4DxmJdBPY7HOBkcEk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CxJ2LhHlNQ+XatBS/CwGd+LgnwL039ryGGqw2waBJfAPrgwJNMCXK9SKymMKDbL30
	 fZt1LAnFvLdJhixcC2HbSSYTKXa2qKIDtrViqEIKn3EljYZZKtzyueSV3eL9MVLVxO
	 2COWVxIn09wVA9WnogeBnID/ly71h7WQgc0M/VQq9Y+pehtVgLhi/JUmJeCVawEs1g
	 qwGcUhIC8hx4ZW4TIgXRoLDepjOHEXS1BmSMrRh1ae4/x0+xvgNPDplXqUomE1qJih
	 q7nofYJU3OjRTci2ofwtwMjp2YHmS663/j/8Wx3dEa+YvkfxS9LAVYXQB4hRcRtEjl
	 8yGrKbuVaLV9w==
Date: Mon, 28 Dec 2026 14:56:50 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Michal Luczaj <mhal@rbox.co>
Cc: Stefano Garzarella <sgarzare@redhat.com>, Bobby Eshleman
 <bobbyeshleman@meta.com>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v2 0/5] vsock: fix loopback ns local-mode SEQPACKET
 permission
Message-ID: <20261228145650.1d3b96f7@kernel.org>
In-Reply-To: <46bfbb00-f9db-4f55-bcca-fb290f45995a@rbox.co>
References: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
	<46bfbb00-f9db-4f55-bcca-fb290f45995a@rbox.co>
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

On Mon, 28 Dec 2026 23:39:35 +0100 Michal Luczaj wrote:
> On 12/17/26 22:33, Michal Luczaj wrote:
> > Local-mode same-ns loopback SEQPACKET should be allowed.
> > 
> > Extend vsock/vmtest.sh to check SEQPACKET connectivity as well.  
> 
> Series appears to have been dropped from Suie and PW. Is there something I
> need to address?

It's still in PW, AFAICT. SUIE is less patient but that's fine,
maintainers are keeping an eye on the tail.
