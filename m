Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263157;
	b=fUz+1B7j8oUQiefK0mACSkbvNSjkXXG4/+my9EtY3Jlw+TRw16vWGlW54Zypl8wtLH8/
	 B69Nm0aaBkm68nFg1DsMH0utEAHL6oOjUfDOA/o4knf0m5K8gvmQApNHSJEM4S+E5pZ1w
	 32Cnrdu1raCezOGMaQ3uRirzY21aBolWGfpuCFqy6+M9nYWjapCJHCPcwK8GeHa7Pk+Z/
	 N8nLOyUBdul69A9sPxPWfA0TshWHUY6Fs2fkXKBX8xy9YAU9+3Xh1bEtSXkOQ+Oli4dk+
	 BOabynDmr9H1KjoFNL8TAi+sMs2Bzme1764BQGihVEsWaAnLyF3Ys2NB3sO3fdhWrsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263157;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=wFrcwCqQoPQgeV9/J2GcBZDBN2VuQdjx2bt8nI6t6pzVvQt4RnQXzmyM4g04aVVbP3Ib
	 fs7c8f705LUj9bEM7cqiOZskjEsQd4t+8Nj5BaOEZZQNWmUjMV31xTFal5qvNfHeHseWu
	 o6dTV2WWkGeUtjRrTZJznb8sfzKdLgyXW51BF6OsyKDgn+M3ABqDaC4QOKQtmTXCDoGIf
	 /0FdB/S3dpq5JqqxfQShH/eCK9h5gZaECjCNpNODk5Z8Q98UNPiIA/8PhpeK19aQ1thHn
	 /oetNXLkqO5x6JNg1/NJGDPf3nsz8tzrZJngjBDl2CTGuNMz9nDFRlq7cuTUyNvWZaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WDPWiKFE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E553E606A322;
	Thu,  3 Dec 2026 01:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WDPWiKFE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A29B1F000C1;
	Thu,  3 Dec 2026 01:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263156;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WDPWiKFECsyl6Dh22hNgCCZ3X+YP9xKNKwG6BJ1Thai1YH0z/DYbv9tqsZa6ZfuBj
	 lZJg+e1BMLNVEYnD+lAywOxs6I1JPsshzqh70W9I6NuCUJs30xlC4VsyHTigOwVROS
	 kinKgi3d0DdIEKiJzV3klbam8lZ77/orE3vyDSx9dV2REEt9EHSQkUTekCcGCV6CDh
	 rB4w6RrTItXm5TIEDpTt2Qrun8UrH1hPBYeyYomPLuR7PXKqn3pOP9nXWs7fEwJT98
	 HDRKjAflND3LuY0jR05oI8oZl6amTI3gUzzgeil4RDssmQVdKG8Bqu35hBdnhbjOdM
	 bkFKG+YybNCnQ==
From: netdev-bot+sinfo@kernel.org
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Jason Wang <jasowangio@gmail.com>, netdev@vger.kernel.org,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, "David S. Miller" <davem@davemloft.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>,
 Eugenio =?utf-8?q?P=C3=A9rez?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Richard Weinberger <richard@nod.at>,
 Anton Ivanov <anton.ivanov@cambridgegreys.com>,
 Johannes Berg <johannes@sipsolutions.net>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Chris Arges <carges@cloudflare.com>, Paulos Yibelo <habte.yibelo@gmail.com>,
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>,
 virtualization@lists.linux.dev, linux-um@lists.infradead.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH RFC net v10 0/6] more virtio-net csum hardening
Date: Thu, 03 Dec 2026 01:59:15 +0000
Message-ID: <179626315509.3305.6607913790638974560@kernel.org>
In-Reply-To: <20261203.rfcv10.52108.0.zakinko@snowrabbit.org>
References: <20261203.rfcv10.52108.0.zakinko@snowrabbit.org>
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
