Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.160
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796284685;
	b=yzcYLFMRghtMrebDwdaAGqsXUvCc9A2ASlbyxQh834zKZR6rDRNTYbe5SHu1eJPuF64k
	 AePWWSXlrDwchxPbBDZ/nR+08C2RA8WmDEZQo7mhT8dmB7soPUst/1xhxV26PU7/jZUrW
	 cky7ghgDMLbrZSuGsDvZOwo5WZURltcApPqD8gagGect0hYol3vu7o9UIH4tO7fWMNCVH
	 noYGqGylvY3xSjkyuf5KuFK2nxdJjiGp1ifseszt2swo9oczNW1jLoMvPWViZf7nSFEoS
	 LJ9BzZDiNajbgkG7xQUVbPjtZsZQdn0pPhG+TTFOcHpEvsJvA5imgUOWHdnmRlDKnpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284685;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=kwhsOuT8YXtCAxicSHqBqj2gM5nLhACY+P7XlBWInUY=;
	b=aeGB0FrnsEYgIzhOQoE6TUkahJFAhwe/mm97igOANJFZbaNKKfN4SUjgA6tQCbPigfYv
	 ZvcbwZhdBETx1fcTGQPN1nb0XkSJgyRrR4LhgMCatFEK+5HYM3LksvTWkw2s7t7am0VsO
	 vhuaDqHphmKf24daUBYS8Z3r2UTuk38fDYoKoyChaTUXvmhWJvxAxgDqJEK2zHr2kgfd9
	 rCD9DZOYy4xPG0zHeoXDj0WjeoCrdAPMr0WjW1SegD1BVbzBZL5xrY1Pr+Qe/RJyhc71m
	 BK2KhkFCJXDqLNBKs9ibAE3rIWkUnIEqRS933C72d5x3SU/Jq15bzxnM036kwHmrpLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eldare.de;
	spf=pass smtp.mailfrom=eldare.de;
	dkim=pass header.d=eldare.de header.i=@eldare.de header.a=rsa-sha256 header.s=dkim header.b=RnmADuIg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.160
Received: from mail-200160.simplelogin.co (mail-200160.simplelogin.co [176.119.200.160])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A55A606A32D
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 07:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A55A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eldare.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eldare.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=eldare.de header.i=@eldare.de header.a=rsa-sha256 header.s=dkim header.b=RnmADuIg
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796284682;
	cv=none; b=qhLymYb0mkWyenrsJX8OS92mkMsu+I1AWVNWgOSCj4k3IcuZd4PS6zb0PlahbkbhWmH40q+Ex4qBwLhNJXCwOIKYx042yacyR5vK9NXipa4j+aWDfyiNCkQ7JNkIbMZjtNWBRET6SUEKun4Nbl4wwvJzpUtinrNrPj6hJ6ajDFJSWPCfyzgfsbc7GzhLuZbAGAtV28pH7W5qfyoD2wQyrIwv8PC9EDvv5UbhJafk8ILeqhJ/sdtR5Po/ZCu9RJaw1I1Q7RMep1iwc6TyoLmLHrrMz8QxI3QUdjuojp1nSGB4Lmg8F097+Jnjq3OS8P71iqC1Z96PXjvZ2n3D4YkS3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796284682; c=relaxed/simple;
	bh=kwhsOuT8YXtCAxicSHqBqj2gM5nLhACY+P7XlBWInUY=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=Pd9+sCRey6LOyUrSnP5z9K9HzeFseRn8ffDggGPqtLPxAwT//CgBz64oiFm6poWtJtAlZRnk9OA+btOVY5PuNYcaQcKYGSk6pIJFmTi3OcGd8j9vJb/aBTdRMfaEZkkcUq9nMDN0LcQxQFIXK8wSqdPFJKdR9TgMIm2HKgeAK4SaNZZo1GNtJwrM8xhuYIZcqwD/4KrwhbvSVX+D2MNrVNlhkVHcvgPghqo0klcQ9iUbFqZIhY6wmdVs3SsdvROQg4yyJD+pO3jUaccIC0gODjy2FvmuDFu8nhBhOeY6CYXINMS9kyxOur4Y6KiIy+cy2bv4P9/E3JZAF/5v7Vsu/w==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eldare.de; s=dkim;
	t=1796284682;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kwhsOuT8YXtCAxicSHqBqj2gM5nLhACY+P7XlBWInUY=;
	b=RnmADuIgaclD4VZ1X4VyplwwnhhkMJuhCzENupdV2o4fl5BXjqCz2LJE04orILzSlTX5iP
	aZI7e4zvQqx5LIQE2X00ZcyXVlmS61UKU635yDQXSzF+YrZMxhbD+mlsO0YHe4URZiXC9Z
	S6aKH6FFnVRIk69Lu9X+hSgW2TUmKi0=
Date: Thu, 03 Dec 2026 07:57:55 +0000
Subject: Re: [PATCH net] vsock/bpf: do not count psock->ingress_skb as data to
 read
In-Reply-To: <aw_g9_8PNUl6BI8o@sgarzare-redhat>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: jrmmhm.kernel@eldare.de
To: Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,"David S. Miller"
 <davem@davemloft.net>,Eric Dumazet <edumazet@kernel.org>,Jakub Kicinski
 <kuba@kernel.org>,Paolo Abeni <pabeni@redhat.com>,Willem de Bruijn
 <willemb@google.com>,Simon Horman <horms@kernel.org>,"Michael S. Tsirkin"
 <mst@redhat.com>,Alexei Starovoitov <ast@kernel.org>,Michal Luczaj
 <mhal@rbox.co>,linux-kernel@vger.kernel.org,virtualization@lists.linux.dev,netdev@vger.kernel.org,bpf@vger.kernel.org,Sashiko
 <sashiko-bot@kernel.org>,stable@vger.kernel.org
Message-ID: <179628468236.8.3720263822159590406.1829255724@eldare.de>
References: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
 <aw_g9_8PNUl6BI8o@sgarzare-redhat>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1829255735
X-SimpleLogin-Want-Signing: yes

On Wed, Dec 02, 2026 at 10:15:32AM +0100, Stefano Garzarella wrote:
> IMO this can go after ---
>
> Anyway, if you are happy with that and net maintainers like it, I'm fine.

Thanks for the review. I am fine either way: I can send a v2 with the
discovery sentences below the ---, or they can be moved there when
applying, whatever the net maintainers prefer.

Jerome

