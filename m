Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752272;
	b=bcePfMdI+EPxnChO5UdQPecZmcTPUmP2IUAN0rg9/mgxaWD66nR+kMIiaZEfdwuFsF3H
	 rwe7LFpCD4A/qb9T0U6YXJOTpuTOs7ylnwNBh3EhG/CV5S+HPRjHGJnc3H/Y9IvQ8LWy4
	 25pJR2QqmKsMg7utpRkkPOYJ5ho8R6gjdLu2qz8Yn/tug2CQ4Opvg0m1zf1CI+hkw3AnJ
	 4/uDSEswELQGzoBcEFnSpznmMN99e6I8qzgILygUlDggEszDcy2JK5HPahGvb2NUc+N4t
	 auGAWTOQQz+5SAj//wu6vHgycxeR6qieYvQ2R30H8L3YfAvViDcgn3Lk2D5gJ+LQaBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752272;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=927gm2J7LzdoiSYMyzNnTOw38m6E23K/s8dCFMEaUEQ=;
	b=GhpXgNjcOjVMuydmM2HWtmJjPOnuZwqRJtjHOY66msdKX19qGZ4coNnRp24WNzM2Jtp4
	 rd7lRqi3nM3DW16/ThzG/22u7vYb4AM1eJHNBYGiazX28UV02NwtK+DNjl8/6hP2JruA2
	 mAkjHQpXezDebc7iPC0O71GQol5RBBApJdbuNLcwxZi3aDPXjgvcqiixURiWizFkascr4
	 CrXUrhs+jxuD0+nOuAUSnuMPRRnWNjn1rkLZ5LNEP/3SY49NZvryb7AZ5jdxaM2Po5d/h
	 Is9NKxEb2vptQerA4k2P1atW6TVZmVeRooO+1z9jox7mhgcP5u6WYnA2sI0d5OAbG/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RH/JLo4Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5B0606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 17:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RH/JLo4Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E6F51F00A10;
	Tue,  8 Dec 2026 17:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752271;
	bh=927gm2J7LzdoiSYMyzNnTOw38m6E23K/s8dCFMEaUEQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RH/JLo4Q7kOQUn7Vi+HxbQDtVywbXKwiukxCFTLgz/HFo+kfB5Hzb7cCs/j+3qFOU
	 h7YG1GnzednjNeFpWORV6tZLMqlye5zGuzQiz8YGurWsY/ZSwbXfVt5A0890QZNFqT
	 ncPOSu4P3v8E0p7sDfsiMxNeEnVMmYLfISD2VRwWKGaVfU2L8sGRoCOekGbiAo2JW/
	 1zsLce5QJqE8ienCHnKMRNM5q8d6F8KkCwrRnmLDFqFNrdTwObb7m76/dhbu5jiSlD
	 uxFkwNP+MmGm4ofSEZ13brYo0HjeKvL1FsHy4YxVaBFFOPuEz6TkaCFcXeRZD+wZXq
	 0r94gKzwhJkGg==
Message-ID: <sashiko-outbox-257198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v12 6/7] net: add a sysctl to opt out of virtio
 net hdr checksum validation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207.rfcv12.87594.6.zakinko@snowrabbit.org>
References: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
 <20261207.rfcv12.87594.6.zakinko@snowrabbit.org>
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
Date: Tue, 08 Dec 2026 17:51:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: virtio_net_hdr_validate_sysctl() write-time capable()
  allows bypass
- [Low] net: virtio: duplicate virtio_net_hdr_validate_disabled() check
  per packet
--

commit a547fecc68f818383e0778aeb03be6984d5ce462
Author: Michael S. Tsirkin <mst@redhat.com>

net: add a sysctl to opt out of virtio net hdr checksum validation

This commit adds a per-netns sysctl (net.core.virtio_net_hdr_validate)
backed by a global static key so namespaces can opt out of virtio net
header checksum validation.

> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index cc8d45286b25e..42a3ef34a0d61 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h

[ ... ]

> @@ -209,6 +234,12 @@ virtio_net_csum_partial_ok_at_offset(struct sk_buff =
*skb, u8 hdr_gso_type,
>  	unsigned int thoff;
>  	int ip_proto;
> =20
> +	/* Failsafe: a namespace opted out of the validation,
> +	 * trust the checksum metadata as before.
> +	 */
> +	if (virtio_net_hdr_validate_disabled(skb))
> +		return true;
> +
>  	if (!virtio_net_l4_start(skb, nhoff, proto, &thoff, &ip_proto))
>  		return false;
> =20
> @@ -252,6 +283,9 @@ virtio_net_csum_partial_ok(struct sk_buff *skb, bool =
has_eth,
>  	int nhoff;
>  	__be16 proto;
> =20
> +	if (virtio_net_hdr_validate_disabled(skb))
> +		return true;
> +
>  	if (!virtio_net_l3_start(skb, has_eth, &nhoff, &proto))
>  		return false;
> =20
> @@ -446,8 +480,9 @@ virtio_net_hdr_to_skb_checked(struct sk_buff *skb,
> =20
>  	old_protocol =3D skb->protocol;
>  	if (likely(skb->ip_summed !=3D CHECKSUM_PARTIAL ||
> -		   (can_validate &&
> -		    virtio_net_csum_partial_ok(skb, has_eth, hdr->gso_type))))
> +		   (can_validate ?
> +		    virtio_net_csum_partial_ok(skb, has_eth, hdr->gso_type) :
> +		    virtio_net_hdr_validate_disabled(skb))))
>  		return 0;

[Severity: Low]
Does virtio_net_csum_partial_ok() evaluate
virtio_net_hdr_validate_disabled() twice on every non-tunnel
CHECKSUM_PARTIAL packet?

virtio_net_csum_partial_ok() checks it, runs virtio_net_l3_start(), and
then calls virtio_net_csum_partial_ok_at_offset(), which checks it again.
When any namespace disables validation, every validating namespace repeats
the RCU read-side lookup twice per packet.

If the sysctl is toggled or skb->dev changes netns between the two checks,
virtio_net_l3_start() has also already filled in skb->protocol before the
second check returns true.

Checking virtio_net_hdr_validate_disabled() once at the two entry points
(virtio_net_hdr_to_skb_checked() before the can_validate test, and
virtio_net_hdr_tnl_to_skb() before virtio_net_csum_partial_ok_at_offset())
would avoid the duplicate check and remove the ternary here.

[ ... ]

> diff --git a/net/core/sysctl_net_core.c b/net/core/sysctl_net_core.c
> index 473c162736d69..04cd2d758ccc2 100644
> --- a/net/core/sysctl_net_core.c
> +++ b/net/core/sysctl_net_core.c

[ ... ]

> @@ -693,6 +695,43 @@ static struct ctl_table net_core_table[] =3D {
>  	},
>  };
> =20
> +/* Protects changes to virtio_net_hdr_validate_disabled_key and each
> + * net->core.sysctl_virtio_net_hdr_validate.  The packet path reads
> + * the value without a lock.
> + */
> +static DEFINE_MUTEX(virtio_net_hdr_validate_mutex);
> +
> +static int virtio_net_hdr_validate_sysctl(const struct ctl_table *table,
> +					  int write, void *buffer,
> +					  size_t *lenp, loff_t *ppos)
> +{
> +	u8 *value =3D table->data;
> +	u8 old, new;
> +	int ret;
> +
> +	/* Root in a user namespace must not be able to weaken the
> +	 * validation for the network namespace it controls.
> +	 */
> +	if (write && !capable(CAP_NET_ADMIN))
> +		return -EPERM;

[ ... ]

> @@ -752,6 +791,15 @@ static const struct ctl_table netns_core_table[] =3D=
 {
>  		.extra1		=3D SYSCTL_ZERO,
>  		.extra2		=3D SYSCTL_ONE
>  	},
> +	{
> +		.procname	=3D "virtio_net_hdr_validate",
> +		.data		=3D &init_net.core.sysctl_virtio_net_hdr_validate,
> +		.maxlen		=3D sizeof(u8),
> +		.mode		=3D 0644,
> +		.proc_handler	=3D virtio_net_hdr_validate_sysctl,
> +		.extra1		=3D SYSCTL_ZERO,
> +		.extra2		=3D SYSCTL_ONE
> +	},
>  	/* sysctl_core_net_init() will set the values after this
>  	 * to readonly in network namespaces
>  	 */

[Severity: Medium]
Can an unprivileged user namespace root bypass the capable(CAP_NET_ADMIN)
check via a confused deputy?

Because virtio_net_hdr_validate precedes sysctl_wmem_max with mode 0644,
netns_core_table_dup() leaves it writable in non-init namespaces.  At
open(O_WRONLY), net_ctl_permissions() checks CAP_NET_ADMIN in
net->user_ns, so an unprivileged userns root can obtain a writable fd.

If that fd is passed to a privileged process in init_user_ns (such as a
setuid helper) that writes 0, both proc_sys_call_handler() and
virtio_net_hdr_validate_sysctl() check current_cred() rather than
file->f_cred, disabling validation and enabling the host-wide static key.

Clearing the write mode bits in netns_core_table_dup() when
net->user_ns !=3D &init_user_ns (or enforcing init_user_ns capability at
open time) would prevent opening it for writing from unprivileged userns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207.rfcv12.875=
94.0.zakinko@snowrabbit.org?part=3D6
