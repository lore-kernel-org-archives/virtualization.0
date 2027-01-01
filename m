Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811163;
	b=IRqbidiSBB4FJN5R9lHuN2NdELWq0sfCVDRLLMilxG+Fhpjw0ly6k/wECSVSaFfMWebg
	 RnWA0N38iPgA8xponEOCQhvbog0hgTUAMB6XeqYYR6bvu+cR07YzksZgIGmwwn6YVKfQm
	 n8yoXvQWef4B3tW5HBYeGkP+mOir+F6htlkarJJ9rjgbUPgLfLsffZmYeSsYlFZOUFnj+
	 QXiehAYJhCSSLW3jH0uf9Fh2eLhpJt5G8wexPWXGyRKDjIzk1a1rZ79ZN9P/hGB9DaHwx
	 PJajh9vXDnLL4kku4Q2I7LzTuwYOtA+26dyqKCaL3M7mWBfEK4RniUo3IN5cJ6m7u/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=oB/kI1UQRRMFtHvM6BEuTdbMw/KBcRuCuQAMExiy0FFN74Kk8OCpOFZRIpcn7AF+PW2+
	 xzpNxPhmoaSduaHNnBBrg/1TIQxDfpK3Jd5ZW4en4v4ETvqnqyCVzVUpXVfDzLe561Plf
	 Pwz11uJXLrvNTe3+0DR08fEfi5GGYjbHo+79zphuCTPi1/O9wGvJvVegDpF2uXbpiqubQ
	 epdEw73B4GCZBb/W7sJD8JvGB2dcVF+fB0GB2a+ZypqRm5bmBPVJi4LOvaDoC4P/D0IxN
	 p8K5yGn+gsDo8hO6O3Xc0C0rrOF1OEUTin/esS291u99PPw9avo2DM/etg/44nxbZbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5m1qGXc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6380C606A31F;
	Fri,  1 Jan 2027 13:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5m1qGXc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 562941F000C4;
	Fri,  1 Jan 2027 13:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798811163;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N5m1qGXcijMMTCENbHxkaH3LO260yPtvLfwW/Wn136q9DgXg7c7MNpCd1jBaEV4rN
	 L75B0s/jia+PLdzDHp0VSUJI8jjNYPbryRmc5fc8qtrTvs5gvMUEzj2C+pEp1qe1h5
	 6YoFDS3xfSNLT+QsMVcXzc0e1weIvIz2ooHxiFNmM0ZbkYgWG3BHM8mmCZ9Bw3t1EV
	 L8dyzW8AMl5o719SInX0uPt5Mlbcszba78BBAKHEnO3lB0wHkwOCHzubND12CjnpgV
	 tRE3szj48729PZ/eKN1W955qOWk/MNrh9mqlkStWRWZ6bERP27bFeyzd65Rkz4ERiI
	 2EzGnb8xLulSA==
From: netdev-bot+sinfo@kernel.org
To: Jia Jia <physicalmtea@gmail.com>
Cc: Stefano Garzarella <sgarzare@osdev.it>,
 Bobby Eshleman <bobbyeshleman@meta.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Eugenio =?utf-8?q?P=C3=A9rez?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net] vsock/virtio: trim consumed offset bytes in read_skb()
Date: Fri, 01 Jan 2027 13:46:01 +0000
Message-ID: <179881116186.3287.4729949477106795643@kernel.org>
In-Reply-To: <20270101134009.45637-1-physicalmtea@gmail.com>
References: <20270101134009.45637-1-physicalmtea@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
