Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357210;
	b=S+HcGNnadKI2gGA2rQXlbUa9/6kOjEM+sCURpHSOFz09AzOcmxTDNnGxy9eJmNGpCFr+
	 X1DHYxUIRe72mqSGZkqk9QLYVvdSjCwI5zt6o7wnE688OdfCSDzKP2Cz8wtiMzD+nPQGm
	 gnW9np7MAVk35aj6aa3qh3CXN1MZOsMKP8MFbZ5apHhEUfpPkb0+NKEzmxTtwsYcCBGNo
	 fcwnQ/WVCFdKkqAKJHNVLtoqYvXTm28dnaA9U+CuGUnNALOk2lRzGiwvI613zuafjPotU
	 lhWLq1jcDiJb2XlInmieL60qG4IfrrTxrTPRCP2QqrS2GkS4oy16giEX/38Vn9qoLfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357210;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=T2jaoXC5Ll6opnZZqjp5YyImJdyywIZHnycpZNPJNCQhHga6vWOXjZOiXEwFiz0az95w
	 EJwO3F34+1fNGs+CJqvb3hzMQCbg50y2vjTZN+IuwnEanvdQoECXo3fW8n/8kMnGqAoMn
	 lf0hABfu1UuhY9HUk58IGjRZMLnFTYRfM8sB8GXGkn+eyQlycmzzbxW43+KOpVhFVsqZu
	 vLrglzWuEYT4pnkASHxRpgt+t1dxAgqtwu2tT+XSFyswOzEirhF5MLr41GuEzgIwxaCQn
	 eR/MkrSkvBOz+wDa9xXAn2IBk9MAg/AYrvltPBqmAtzpViUFmNxXmKw6pNfZ9mDs9Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0KdBX6Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622FF606A330;
	Fri,  4 Dec 2026 04:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0KdBX6Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1CFB1F00934;
	Fri,  4 Dec 2026 04:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796357210;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F0KdBX6YNU31AXbGS/4JEgGLUuWoq3+s7wPT/gUS/Ey24uGujZlFmVJfDdDv6RXM7
	 ayOFqGLvuZOTXv1v6FdAqlk8UUghvBD55MMbNSD2iNQIafodfE7HVFaOaoux0reFP4
	 u8wd4bvja/c9nGgq/+NU1XGZ57GekaRFovOMQQoQUGsNmRYCeQ4DZYRD4lQgqHcR4K
	 aKgqOayasyEyH8LEKVIEV5/wqERqWIy/V7MwNX3ryFsutPaN6BgRe6jz4e38YwepC9
	 CkQgrj1TjHJ0XmPrxqY+9FM0frmvwmTwtDX3Z51rI6Ik7Crv4LrVU2S+GLqX3IrSHV
	 0F9vfA8V2uqjQ==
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
Subject: Re: [PATCH RFC net v11 0/6] more virtio-net csum hardening
Date: Fri, 04 Dec 2026 04:06:48 +0000
Message-ID: <179635720832.3305.6368725752488427651@kernel.org>
In-Reply-To: <20261204.rfcv11.99731.0.zakinko@snowrabbit.org>
References: <20261204.rfcv11.99731.0.zakinko@snowrabbit.org>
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
