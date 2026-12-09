Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811794;
	b=0Y5Bs07kW7s3I/bjKMty6YUyxlUEmqJFJH3nD5v5QOsxD8zyGqV683KlsYp4zjuCz9cC
	 dt9uH2b1utGy8ASXe6XlWL6lIVBbXLIjx4CWC07asHSonB2gg5OyYG+ZejR3cIniCi87+
	 FNr6uNAFFfrbSiiQOreGFCK9Y18O8lSDp21Cfny8BrrVDLzEXuKKpuH6yB8CviJvz5jqx
	 m92SPDC77lYbtE9Psr8PzY3ThBE1rOj5vERcN2qULkcH3jhdgTlmXR/Ce9G866yAa15eH
	 6m9KlkbmxovpFUDDA0H/2vzLG6KUNEBveVXFd5Qy8wfKZB7AZeT2UGnJXPixwxwRpaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=sPDBZpXyNTSwPsY5+gqLOAlNPRKJci6vraZAFP8lFDA3I3k44BSzuAs6Kf9q8w7qf7o/
	 tyNJFjAKEVLvcXOtRzj0xxDaXuAi24NE+dp6LyuLSPV9jxRD+gSej8xfPmJ+hfUbN1VxU
	 vVhmr4z7wHIZU1dr2qkQnlvd7rUEogrc/mTxwdD3dghrz6jJMdHRwKaGWrlDBKQNbWoNU
	 o0KbwLVDrjVFykfFLFtC81cO7lVm6AKXPKrME054IV8gckW/pUHd/8cBF8Yf4nuD1YgoP
	 guiDEP5Qyyx41+GNdaUVWfHMEOp2pSlBoDklTyawSMJWQeQFeckaabDasP8vVdAJP+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkblhN19;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A479606A32D;
	Wed,  9 Dec 2026 10:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkblhN19
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21E451F0092B;
	Wed,  9 Dec 2026 10:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811794;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WkblhN19wMCj3Or+6RBuiGkJsqLYY6HahLiwJ4OWVG+4/jy5TkbAeq2CMWSRXh9VT
	 Wuf0R8vXVkA6EsEq7voInt8fLL2npq78Cte556YG+BJ+h0nRRus8qk3i9XtHoH3Cu2
	 rXnAObPf+n0lESSRIcxWsOJsZjLeJgO64MhDolzKupm1yPq7LWHT6ocE/A52wtby9C
	 Itqr1G0wKMvfDKZFXBxO35Zq0OgEMvN/6ittlnIaaeucTgu+q4XNAdfhMxJO/N7yWE
	 u6REZu29cf1tEwe7CEd9XEM1jtbYP9wzhyl3KmQCZ8rtN+wHLN7OynmdC6q+Veeen2
	 f4mVoIgd/OiGg==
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
 Jiri Pirko <jiri@resnulli.us>, virtualization@lists.linux.dev,
 linux-um@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH RFC net v13 00/10] more virtio-net csum hardening
Date: Wed, 09 Dec 2026 10:23:12 +0000
Message-ID: <179681179264.3307.3490057953987648970@kernel.org>
In-Reply-To: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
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
