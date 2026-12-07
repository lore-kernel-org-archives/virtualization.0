Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650701;
	b=K62Xxoq5RxRg6HeHOKlGrrLtXsQhT8/5CO1vQOHOWpa52lTL2Eu5gINn16tXqrawjwnV
	 KbN8aD38P/duC0Cbjbtja16aTQHXQwfaXs/9HCMxS8he5CfdQlIKqTLY75J1SuEzhcnMI
	 Muno9MO9ipkRKksN7l6hpcYtDR1R5JHQIikaDb8TppQIOp3SJmuARlzHG11gqDsHARpb6
	 3+MmdAg+GuZtELm5vjsEl2GZD1IZtKjNMOYEjFWfzBMSByxetW7qBfprkgHXnJGQeFNaL
	 KzC/eBclHwvLwFjit9NiE94VXJhbbVY+okF+g+n7Ej4sTa5kJmrqBVpiINRNNXBEqQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6IBKmObg594Tos6iaMQN+Er1G+89grcjoY/DtKMV0Vw=;
	b=4hSZ1HKYiwcar+W3ylsM8lCNjmssejcZwGZt6YACmvXsOMZT/mBWFR+iHXnW+f6+2p5n
	 F9cSdCb9R5GEgmckOQ1ylAzMQI1o0ssus0b2c992/6Fnsnn1FeuYIpJ/6jdzv8ufYs1Qy
	 NIMXr5Wqqvv0vDClctGwaCAq9LFNpJisP6Ddm74ouUN/EWfiHqxXfix3vLGlwDQtoosMP
	 3fXchp8yQvk9Eewj50pIvZuU7kubK+gUIPETNKkeKcbSiLHRe7J3+daPBhCVY+EFQuWSQ
	 lNGEhgK49dR3XP5hAodkDjmIIXgn2hr2/k4tMSnvpn2LrJmoYoFaW3Pad1a+vjxkdmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dSGt/mod";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C57606A6A0;
	Mon,  7 Dec 2026 13:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSGt/mod
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B4091F00A20;
	Mon,  7 Dec 2026 13:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650700;
	bh=6IBKmObg594Tos6iaMQN+Er1G+89grcjoY/DtKMV0Vw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dSGt/modHuorLUqie5illPqDJMoSVcc8VJKS0/5NsMrAIo2q6DQbwj44oayCXVnEj
	 x4k4MjOwNv4QgGnWgXFPcBiZSm1v7PU2GOMLmWfRvyZgljM1bOT6tiypfqkqSmE/VX
	 fT8sJGvjja/eOxnOKMS3d3+te0BhwhTRwu45XQ42LMbTOY0xmt/RUkWgXwObU1Yeac
	 KtAiC1DI+p0loN/QY0nmE2VQFR2spEUFhyYLgShxIVw+FHwmW6PApAFfIBnKrFGl1f
	 5z9yZVeV51CyqI+remOFIPIhCp7Qv2kBCQr66SmqGv/k4Hr16atJUoVxsAyEU9338P
	 obtMoTaxBh1xg==
Message-ID: <sashiko-outbox-254153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 2/2] vhost_net: drop TX packets with a bad header in
 the XDP batch path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261206132636.17250-3-yanhaishuang@cmss.chinamobile.com>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
 <20261206132636.17250-3-yanhaishuang@cmss.chinamobile.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:38:20 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vhost_net: unnecessary vhost_tx_batch() flush when dropping bad
  TX packets
--

commit d920e9dee59467383cd1b3069751066e47dda324
Author: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

vhost_net: drop TX packets with a bad header in the XDP batch path

This commit updates handle_tx_copy() to drop malformed TX packets when
vhost_net_build_xdp() returns -EINVAL or -EFAULT instead of discarding the
descriptor and exiting the loop, while falling back to the single-packet
path on -ENOMEM.

> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 30ed1c8150c9a..107ee354ef90b 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -824,11 +824,11 @@ static void handle_tx_copy(struct vhost_net *net, s=
truct socket *sock)
>  			err =3D vhost_net_build_xdp(nvq, &msg.msg_iter);
>  			if (!err) {
>  				goto done;
> -			} else if (unlikely(err !=3D -ENOSPC)) {
> +			} else if (unlikely(err !=3D -ENOSPC && err !=3D -ENOMEM)) {
> +				/* Bad packet, retrying can't help: drop it. */
>  				vhost_tx_batch(net, nvq, sock, &msg);
> -				vhost_discard_vq_desc(vq, 1, ndesc);
> -				vhost_net_enable_vq(net, vq);
> -				break;
> +				pr_debug("Fail to build XDP buff: err %d", err);
> +				goto done;
>  			}

[Severity: Low]
Is the vhost_tx_batch() call still needed in this drop path?

Previously this branch flushed because it discarded the descriptor and broke
out of the loop.  Now it drops the packet and jumps to done without calling
sendmsg(), so there is no TX ordering requirement to flush prior batched XDP
frames.

Keeping vhost_tx_batch() here flushes partial XDP batches on interleaved bad
packets.  Since it still calls vhost_net_signal_used() when batched_xdp is =
0,
consecutive bad packets also cause per-packet used-ring updates and guest
notifications.  Removing it lets the loop top and exit handle batch flushin=
g.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206132636.1725=
0-1-yanhaishuang@cmss.chinamobile.com?part=3D2
