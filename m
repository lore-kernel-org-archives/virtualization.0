Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247870;
	b=VEccL7fZ/gykcKvirmDNbhpj8Ukv23bO1kdMfEhnw87nfSR6ouZnETVjOUI/3gTsdmaU
	 TJHT1LHwdPE9tqoMTUaYNpBj4WpjZNZRqSdQo+00Vrxa7LyZaCBn1RlWFRaj+dbCb1lZh
	 cZ7bR3ETT36uQYFq8fWy+KMk5xoR62RwmS8ku/Sk0l0V74zqjwBzLlNy0mmY1PwxDImLX
	 aiyC1xjPYC0F3k7j+KOSO7V5BjrIuR91tqPT9MWB2/wjxMsUsyWBhWfp+1xtVXpaDSQjl
	 vnQFKtXlh4oP+AQFSxhCFzTyqtvZLTen1rSQ7Jfja5fxCW67/qdjy6AM+n4sowNX7VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247870;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XcNpknpJaryScg4XdKjFOlo0GDY/wqZSSMgO04uLabo=;
	b=o9bekJWmhpF2iJNETYVfItf8YcYj7qMMJ5rdc1f0Kg7tife1cr8eGj4OC+Nx0bzM+J68
	 klQV4rrH2Kqan66mAp2xBIFbcvLLYVUK/Ej2RRaC0BomrYfy9lMVHzOL9eMXl9zvuxEL+
	 fURbIusWx7MtsjRF+Q+n9hY8CEgu3tB4/eUCvzgsBAjwaoBjWAqfXsWGAmghy72Ye5xKK
	 pEvVBgIr4l6Wi6MUVB7n7hsL1k72XuFJFnbv+N7bZvn8I4SO7WTSNgHyy4aEShvkU1uyd
	 Cxo8NSW399eXk1QA51aQrWqwNBzX3x/S5qSIt1zOrTSvTIKDzrnowHV7tOLcoJQ1Zsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLY5exmP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10EE6606A322
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 21:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLY5exmP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68BCE1F0089B;
	Wed,  2 Dec 2026 21:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247869;
	bh=XcNpknpJaryScg4XdKjFOlo0GDY/wqZSSMgO04uLabo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nLY5exmPGtfjkKtpLufoL2CxDjXm479xytA7A1rKA1H17P80nARGPXwNNhDvyAP1V
	 r55NhRcbsq0Lgz+K39Yk3+U+vjq+NLA1HJ3jTIfKWNzRUSPTJLa5b/FAKm7Gn5C5qt
	 7+6DWfTWhQNBQg+5bwUHMXKrRvTSbJNeVrohjetPW9F9DNOL/t/E3Dj2l0JbAQWmME
	 /HaE+mc942hIyFTw5BN9JJC1eaAWoI7pHMrHeeOQ3/134JbD6REhtraqlWQgADiSCb
	 ZP9CxDeYk4VP5q00WWz8XLxgF0U0cxKQKFokn3ax7wfMyx9LKx3H8CoR6Ic+PLg6E9
	 zcsH3YCh/bktQ==
Message-ID: <sashiko-outbox-246657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 0/2] vmw_balloon: Add arm64 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerrin Shaji George" <jerrin.shaji-george@broadcom.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
References: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 21:44:28 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202213821.2233=
3-1-jerrin.shaji-george@broadcom.com
