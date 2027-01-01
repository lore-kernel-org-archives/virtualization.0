Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833302;
	b=4XXnKSEfLny4uevjKhVAvD2LBErD0S/t7pAt6sGIhjIODSAT+MOUrYus2fYisJgyOmE0
	 5Te0sFYwsPOzXWkxlbSCYXtDWOcKVc92pr4Cr3OPOFjYTT1MQmHaQKopEHPz7CeKZu0q6
	 yld40fuztUJ6xorr83wc1yrRSz8U0uOPGk6Mq7ElhW3oF0xOb9hhRrT89/J6vFWde6VbE
	 5ukH/YqDEGCOiyPjwfEZRVdS9uvaBA9yJ4ibLVNdaKZxRzVrioVbtXKTcTkH488c3yKuu
	 4ioBDToUzsFX9Q7b37p5yxnFisoJ2/UO0ImS+MMb6IoWr30crsRyyjOceZaxEuToZrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Wg1zQU24gOBygGTzEP+qTI+MvhpHGQwgEw1EAJJ35s=;
	b=KXIYBhEeh7hbzzehe2DjQgp9euQpZG5TTmIHeICLJHaHAwq6rW6UwnFiogeY8+Ge0nSm
	 kze6r3etwveAAquTFjB5YHILRlSutrN7AdopVZ3fo7mPoMza+XAZCOh2QiFV/SBYFbE4w
	 sTKWgqzEG5N0NnXBlihPM3J/is5ZXG//ZJexsV3gN2Ip5tzF9GQ+cqm76wjSzcqtC178T
	 ifs7RJXnadmXmMEswhrcMeBlcj176lOb9X2JH5oDRJzD1qrTF2NO3dKptBpUo/1JSIRa0
	 kDT5a6RVBiPJuA5SKW9WU1Ru+nJsao6AV4RX1tnwGcwl4WpJVa82GFB28nmJGmtbuVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbaAeiVQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1295C606A31F;
	Fri,  1 Jan 2027 19:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbaAeiVQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F0931F000C4;
	Fri,  1 Jan 2027 19:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798833301;
	bh=/Wg1zQU24gOBygGTzEP+qTI+MvhpHGQwgEw1EAJJ35s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZbaAeiVQ06qTusyQZO6wJUkGRoQ52ETjYDeKz5APJJqDnXLNgBZX4EkyZYWliomTe
	 1VzLK3duR2sHgFRgY4pQ9zYT86su2QkWYBRKhT8dCnQ6APOMFBcdYE54wesvPm4lHP
	 08oxnZl3kAi2D27M6GguWp9bwEyIcN7+hZ8efXpHLW5YaTGdJwkhdEsyXUKdowvOcj
	 U2MbbRKBiMDEcyzzviIUVwMzZBs2Qgf027dmAIIov2QhJ8+sPmTlaGBGKArcJaXoDk
	 JDRK6DVmb1y0RZsCu56fyVmLF412H93GPGvEdPlTd6MnCKan8kl7ON+W1HFAbgikNW
	 uU+mQqdIdqAFg==
Message-ID: <sashiko-outbox-294986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 1/3] virtio_net: set the number of queues without
 VIRTIO_NET_F_MQ
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261231195354.463712-2-omermetekaya0@gmail.com>
References: <20261231195354.463712-1-omermetekaya0@gmail.com>
 <20261231195354.463712-2-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 19:55:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] virtio_net: virtnet_set_queues() commits stale RSS table on
  XDP detach
- [Medium] virtio_net: virtnet_set_queues() rollback clobbers
  rss_hash_key_data[0]
--

commit ad5d408e439c3987170648184a04795f466e6286
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

virtio_net: set the number of queues without VIRTIO_NET_F_MQ

This commit updates virtnet_set_queues() to use the RSS control command
to change the number of queue pairs when VIRTIO_NET_F_MQ is not
negotiated, including when a user-configured indirection table is in
place, and returns -EOPNOTSUPP when neither feature is available.  It
also adjusts virtnet_xdp_set() to use virtnet_can_set_queues() when
deciding whether dedicated XDP queues can be allocated.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 0e4e9f471313a..122253fc8fd2c 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -3821,6 +3827,19 @@ static int virtnet_set_queues(struct virtnet_info =
*vi, u16 queue_pairs)
>  		goto succ;
>  	}
> =20
> +	/* Only max_tx_vq changes, the indirection table is set by the user */
> +	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ)) {
> +		old_rss_trailer =3D vi->rss_trailer;
> +		vi->rss_trailer.max_tx_vq =3D cpu_to_le16(queue_pairs);
> +		if (!virtnet_commit_rss_command(vi)) {
> +			vi->rss_trailer =3D old_rss_trailer;

[Severity: Medium]
Can this whole-struct assignment overwrite vi->rss_hash_key_data[0] with
unspecified stack padding?

struct virtio_net_rss_config_trailer has 1 byte of tail padding at offset
3, overlaid by vi->rss_hash_key_data[0] via TRAILING_OVERLAP().  Writing
old_rss_trailer back on failure clobbers that key byte with unspecified
padding and may leak a stack byte through virtnet_get_rxfh().

Saving and restoring only vi->rss_trailer.max_tx_vq avoids touching
offset 3 (and fixes the same pattern in the earlier rollback block).

> +			dev_warn(&dev->dev, "Fail to set num of queue pairs to %d, because co=
mmitting RSS failed\n",
> +				 queue_pairs);
> +			return -EINVAL;
> +		}
> +		goto succ;
> +	}

[Severity: Medium]
Does this commit a stale RSS indirection table when XDP is detached?

While XDP is attached with dedicated queues, virtnet_get_rx_ring_count()
returns the expanded vi->curr_queue_pairs, so ethtool -X can install a
user indirection table referencing RX queues >=3D curr_qp.

On XDP detach, virtnet_xdp_set() calls virtnet_set_queues(vi, curr_qp)
without validating the table against curr_qp.  This branch then commits
max_tx_vq =3D curr_qp while vi->rss_hdr->indirection_table[] still points
to queues >=3D curr_qp.

If the device rejects entries >=3D max_tx_vq, virtnet_commit_rss_command()
fails with -EINVAL and XDP cannot be detached.  If it accepts them, flows
still steer to queues >=3D vi->curr_queue_pairs that virtnet_rx_resume_all()
and virtnet_open() do not refill, silently dropping packets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231195354.4637=
12-1-omermetekaya0@gmail.com?part=3D1
