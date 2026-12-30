Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613808;
	b=HsPVRNTtcQuSL6fSw+cvJgHufsFgceLMKQpONMgGkSHKIZUV8LrdHOU1q0yc6Q0bTJIs
	 FT/JpTMW7X7QWhIYOMZ/IhDsn98BXCGANy/Be73iOAX1zqgjAgG5LkkSdFO9DC40c4hqF
	 DcJ94o0KdYpjGAyfXg126VN2NChK8YF/onAF/7xL2eCJ3V8oR+BRgM5+yQJCPNIB1rL0c
	 Z190VfjYiEKOOc9rF7lIxvmIgAQ33YmCdcxFQ1iDBWuKAXoK1sYY9PBIx8N3BtCQuFA+x
	 tkd4pnfPjvQePNU3MqNWCu+koSg1wY7eVzeK/wPUcoTr6FFvIK+MPX0zPbVqvXp2ulA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=QEGfHbHrtW/zkbwfXEPOv8XD8wQIDWJko+YLJ2Z9jTaQ5hSjtNzOB0kAkDAL9zAZIMMc
	 eUDOCd83XXv00IMROzQOzRA5W3j8tIAV9pLifAs99UBtWyeQdxacEG0PkfMx4vKTuR8xd
	 kYf5VJAxfOl2OfkpsyP+IGEc+nuD1PraXNMUTIqNi4cqnDW+HQaDfv41evvVvmeEAkR7z
	 9cXDJO8cwSrPHXhNFtwiZqrE841FWOTCIo4g90LZx4Hsee+ScTwHlhqohWk527dqwFxtu
	 C28DeUg2mFpq6iRM5Xg6NqWmVRui8uAiQGjxerZMk/seIW01HqU46APbwbwM5q9070A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNME2BlZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE61606A31F;
	Wed, 30 Dec 2026 06:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNME2BlZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A75D11F000D9;
	Wed, 30 Dec 2026 06:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798613808;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VNME2BlZ3ImMNaEaMpBZsO2RhgBEBlKh+gsLTzRvGSOKdcVVbyn4hNbaJjb9Oq2WQ
	 zl7p3TttkrZQdJcqGPvZZs8Elpe+Ej1d159rftmqfn8fyCBS/MkrXr8ib7rjM84HpK
	 6X2RtBhgRVg/qlqnR3zHkz1XP1y3CkNspqroMc7V1QNGmIZpA8NPe/vSAqHD8YYRMF
	 6ElBgcEmPJq99wHJz1ri9XtlVS3RLP2io7NSeTuin4qnCmOUYZE2qNN165FwLDYSTK
	 1bJIqCmLwwkIT2Xf2TnNmUDhWov68nkv2yfv43fodpuonyLsMP6B+L4iAGPp/a+vpY
	 8c7KnCNvtkn9A==
From: netdev-bot+sinfo@kernel.org
To: Ziheng Wei <zihengw03@163.com>
Cc: Tal Gilboa <talgi@nvidia.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 Jason Wang <jasowangio@gmail.com>,
 Eugenio =?utf-8?q?P=C3=A9rez?= <eperezma@redhat.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 virtualization@lists.linux.dev
Subject: Re: [PATCH net] net: dim: clear dev->irq_moder and free after
 unregister_netdev
Date: Wed, 30 Dec 2026 06:56:47 +0000
Message-ID: <179861380716.3287.1704634883027934169@kernel.org>
In-Reply-To: <20261230064942.2565771-1-zihengw03@163.com>
References: <20261230064942.2565771-1-zihengw03@163.com>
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
