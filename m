Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612972;
	b=U6g1XLYJn5tu+11Z6CBY/BFg/ljohQsRinGJ87WtEDXEfop+RvDZTZPgSos0phm7T5bc
	 tg10ntf9dzrr5oCdY2+026CPI57PmqttkJVHCMsyzXcwzFkdYQ8PYwPRSMY58Wb6/1VRb
	 HRe86U2AswsucbDtZ2aiyWwpwXxnU+lY/DVD/zRNKyKc1PIqa6jN5yJrvgRqnIRAhwq4F
	 djophn/9Nbg0OukIW2RcJBPdN7TRz/ewN1LfFCM7QnkD2eb9FkInplRyZxG82aidj61eT
	 TpGegPg4VGMpViJ+gPeotWtesSADEWP9NHQz+Y0R8QdLIj9w/QAA28upMxpJe+AVnIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612972;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nUgJnI2PGieknRhbSLM6NEuyBcKcScr8gaeoXflAuZ0=;
	b=Mp0TSY+HR6hHiGPlK3+t73bL6XVCV4vLjDOCGcVc46p+5leEuF1p7AW9yWPUDrnzM/FW
	 Aoj6+dCrsuGejhiOs1mXYgnk6GLr5hmgDQhd+q4elErCv/ruYgh1RWr9XCeW3ParVYluY
	 be2xIIAbJENYKtpR30omAPm1CoApYqEcvq/1K98Yd2BB4djBw9U0DWSwZEgpFJPVQriBg
	 QWBxjif2mAfNdnqmGJTYu/msMuGJHGb5XgiZ0L3ieiZUSSdxMdc2YUAqca0SNU51o/6DU
	 AEA2cbnmuFPIrAdQSpSEYd2UFl25vbxNg3BV7K1SAmNYHCoIODtfXMrSZUSZzAUuLXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQ9rYuFC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB2F606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 16:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQ9rYuFC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA5221F000DB;
	Fri, 18 Dec 2026 16:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612971;
	bh=nUgJnI2PGieknRhbSLM6NEuyBcKcScr8gaeoXflAuZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UQ9rYuFCPoMGGKfS4b7TVseLT+WCcpUVhX+fzIoASMdnOq+UELDWnaR4RHwNybepz
	 QKu2mes8Xnf56WybHJajLtEws6k1XuYGthcFZvUFVeAbNL4ChMpqsUNIhvSI/70Hn8
	 BUePtWPIq/djArz/sD1qYVqp2zUr3EoNV/ym2nnSgvkG3T/VaCT6AstnWBkC+inpJ9
	 L9TlyFkd+hq04DoVAtEuEt3nQm/a7LBMVzebX8S7JUzGFeuLdCogzmg4xghW6rlvR7
	 zJ7Z/xrhMyP53kmXX9KAeNByi8EHhpX3W8qa3wh8RLCUSO0RNTSuE/dJqIsUDYdCBJ
	 5u6cvSA7tBcVg==
Message-ID: <sashiko-outbox-278228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v14 15/15] selftests: net: tun: check what
 becomes of a virtio checksum request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217165415.20980-16-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
 <20261217165415.20980-16-zakinko@snowrabbit.org>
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
Date: Fri, 18 Dec 2026 16:56:11 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] selftests/net: big-endian mismatch in vnet_csum_tnl_fate()
  and vnet_csum_fate()
- [Medium] selftests/net: short_frame() overshoots 32-byte LL_MAX_HEADER
  on teql0
- [Medium] selftests/net: tun_vnet_teql_setup() failure leaks clsact
  qdisc on teql0
- [Low] selftests/net: CONFIG_NET_SCH_TEQL=3Dm causes tun_vnet_teql to
  skip
- [Low] selftests/net: tun_vnet_teql_setup() asserts instead of skipping
  missing deps
- [Low] selftests/net: unaligned char buffer cast to tc_u32_sel in
  tc_egress_drop_u16()
--

commit 0e3610debc4dcab1d85ed00b06a6c3b9cb9cb97d
Author: Showta Ishizaki <zakinko@snowrabbit.org>

selftests: net: tun: check what becomes of a virtio checksum request

This commit adds selftests in tun.c to verify how the stack handles
VIRTIO_NET_HDR_F_NEEDS_CSUM on tap, tun, and teql0 devices, along with tc
netlink helpers in tuntap_helpers.h.

> diff --git a/tools/testing/selftests/net/config b/tools/testing/selftests=
/net/config
> index 3e7ce41bd64dd..313439eb3793a 100644
> --- a/tools/testing/selftests/net/config
> +++ b/tools/testing/selftests/net/config
> @@ -108,6 +108,7 @@ CONFIG_NET_SCH_HTB=3Dm
>  CONFIG_NET_SCH_INGRESS=3Dm
>  CONFIG_NET_SCH_NETEM=3Dy
>  CONFIG_NET_SCH_PRIO=3Dm
> +CONFIG_NET_SCH_TEQL=3Dm
>  CONFIG_NET_TEAM=3Dy
>  CONFIG_NET_VRF=3Dy
>  CONFIG_NF_CONNTRACK=3Dm

[Severity: Low]
Will CONFIG_NET_SCH_TEQL=3Dm cause the new tun_vnet_teql test to always ski=
p?

sch_teql creates teql0 in teql_init() and has no MODULE_ALIAS for
autoloading, and tun_vnet_teql_setup() skips as soon as
if_nametoindex("teql0") returns 0.  Setting CONFIG_NET_SCH_TEQL=3Dy (or
loading sch_teql in the test) would let the test run on kernels built from
this config.

> diff --git a/tools/testing/selftests/net/tun.c b/tools/testing/selftests/=
net/tun.c
> index 041bba5952cd5..ea3b7b6862ee7 100644
> --- a/tools/testing/selftests/net/tun.c
> +++ b/tools/testing/selftests/net/tun.c

[ ... ]

> +static int vnet_csum_tnl_fate(FIXTURE_DATA(tun_vnet_csum) * self,
> +			      uint16_t dport, const uint8_t *tnl, int tnl_len,
> +			      bool inner_eth, int payload_len)
> +{
> +	struct virtio_net_hdr_v1_hash_tunnel vh_tnl =3D { 0 };
> +	struct virtio_net_hdr *vh =3D (void *)&vh_tnl;
> +	uint8_t frame[VNET_CSUM_MAX_FRAME] =3D { 0 };
> +	int len, inner_nh;
> +
> +	len =3D build_udp_encap_frame(frame, dport, tnl, tnl_len, inner_eth,
> +				    payload_len, &inner_nh);
> +
> +	vh->flags =3D VIRTIO_NET_HDR_F_NEEDS_CSUM;
> +	vh->gso_type =3D VIRTIO_NET_HDR_GSO_TCPV4 |
> +		       VIRTIO_NET_HDR_GSO_UDP_TUNNEL_IPV4;
> +	vh->gso_size =3D 1000;
> +	vh->csum_start =3D inner_nh + sizeof(struct iphdr);
> +	vh->csum_offset =3D offsetof(struct tcphdr, check);
> +	vh_tnl.outer_th_offset =3D ETH_HLEN + sizeof(struct iphdr);
> +	vh_tnl.inner_nh_offset =3D inner_nh;
> +
> +	return vnet_csum_fate(self->fd, self->psock, NULL, vh,
> +			      TUN_VNET_TNL_SIZE, frame, len);
> +}

[Severity: Medium]
Can vnet_csum_tnl_fate() fail with -EINVAL on big-endian hosts?

virtio_net_hdr_tnl_to_skb() unconditionally parses the tunnel virtio header
fields and __virtio_net_hdr_to_skb() as little-endian, whereas this helper
writes host-endian values and tun_open() does not enable TUNSETVNETLE.  On
big-endian targets, the kernel sees byte-swapped offsets and rejects the
tunnel packets.

In addition, packet_rcv_vnet() reports PACKET_VNET_HDR in native endianness
via vio_le(), so vnet_csum_fate() comparing rvh->csum_start and
rvh->csum_offset directly against vh will also return -EBADMSG on big-endian
hosts once the write header is little-endian.

[ ... ]

> +FIXTURE_SETUP(tun_vnet_teql)
> +{
> +	struct sockaddr_ll sll =3D {
> +		.sll_family =3D AF_PACKET,
> +		.sll_protocol =3D htons(ETH_P_IP),
> +	};
> +	int flags =3D IFF_TAP | IFF_NO_PI | IFF_VNET_HDR;
> +	int one =3D 1;
> +
> +	self->fd =3D -1;
> +	self->psock =3D -1;
> +
> +	/* teql0 is in the initial network namespace only */
> +	sll.sll_ifindex =3D if_nametoindex("teql0");
> +	if (!sll.sll_ifindex)
> +		SKIP(return, "No teql0 device (CONFIG_NET_SCH_TEQL)");
> +
> +	memset(self->ifname, 0, sizeof(self->ifname));
> +	self->fd =3D tun_open(self->ifname, flags, 0, 0, NULL);
> +	ASSERT_GE(self->fd, 0);
> +	ASSERT_EQ(fcntl(self->fd, F_SETFL, O_NONBLOCK), 0);
> +
> +	ASSERT_EQ(tc_qdisc_add(self->ifname, "teql0", TC_H_ROOT, 0), 0);
> +	ASSERT_EQ(tc_qdisc_add("teql0", "clsact", TC_H_CLSACT,
> +			       TC_H_MAKE(TC_H_CLSACT, 0)), 0);
> +	ASSERT_EQ(tc_egress_drop_u16("teql0", sizeof(struct iphdr) +
> +				     offsetof(struct tcphdr, check),
> +				     VNET_TEQL_CSUM_SEED), 0);

[Severity: Low]
Should these setup checks call SKIP() instead of ASSERT_* when optional tc
support or CAP_NET_ADMIN is missing?

Unlike the other fixtures in tun.c that skip on unshare(CLONE_NEWNET)
failure, tun_vnet_teql runs in init_net.  When teql0 exists but the runner
lacks privileges or the kernel lacks CONFIG_NET_SCH_INGRESS,
CONFIG_NET_CLS_U32, or CONFIG_NET_ACT_GACT, these assertions report a test
failure instead of a skip.

> +	ASSERT_EQ(dev_set_up("teql0", true), 0);
> +
> +	self->psock =3D socket(AF_PACKET, SOCK_RAW, htons(ETH_P_IP));
> +	ASSERT_GE(self->psock, 0);
> +	ASSERT_EQ(setsockopt(self->psock, SOL_PACKET, PACKET_VNET_HDR, &one,
> +			     sizeof(one)), 0);
> +	ASSERT_EQ(bind(self->psock, (struct sockaddr *)&sll, sizeof(sll)), 0);
> +}
> +
> +FIXTURE_TEARDOWN(tun_vnet_teql)
> +{
> +	if (self->psock >=3D 0)
> +		close(self->psock);
> +	if (self->fd >=3D 0) {
> +		dev_set_up("teql0", false);
> +		tc_qdisc_del("teql0", TC_H_CLSACT, TC_H_MAKE(TC_H_CLSACT, 0));
> +		close(self->fd);
> +	}
> +}

[Severity: Medium]
Does a failure in FIXTURE_SETUP(tun_vnet_teql) after attaching clsact leak
the qdisc on teql0 in init_net?

kselftest_harness.h keeps _metadata->no_teardown set until setup completes,
so FIXTURE_TEARDOWN() does not run if tc_egress_drop_u16(), dev_set_up(), or
socket setup fails.  Because tc_qdisc_add() uses NLM_F_CREATE | NLM_F_EXCL,
the leftover clsact qdisc causes every later run of tun_vnet_teql to fail
with EEXIST.

[ ... ]

> +TEST_F(tun_vnet_teql, short_frame)
> +{
> +	int hlen =3D sizeof(struct iphdr) + sizeof(struct tcphdr);
> +
> +	/* Below hard_header_len the socket refuses the frame: find it */
> +	while (hlen < 512 && vnet_teql_send(self, hlen) =3D=3D -EINVAL)
> +		hlen +=3D 4;
> +	ASSERT_LT(hlen, 512);
> +
> +	EXPECT_EQ(vnet_teql_send(self, hlen), 1);
> +	EXPECT_EQ(vnet_teql_send(self, hlen + 20), 1);
> +	EXPECT_EQ(vnet_teql_send(self, hlen + 39), 1);
> +}

[Severity: Medium]
Does starting hlen at 40 overshoot hard_header_len when LL_MAX_HEADER is 32?

When neither CONFIG_HYPERV_NET nor CONFIG_WLAN is enabled, LL_MAX_HEADER is
32, so the first probe succeeds and the loop exits with hlen =3D 40.  The t=
hird
check then sends 79 bytes, which exceeds packet_snd()'s short-frame thresho=
ld
of hard_header_len + sizeof(struct ipv6hdr) (72), leaving
skb_network_offset(skb) at 32 instead of 0.

Because u32_classify() matches relative to skb_network_offset(skb), the
egress filter checks payload bytes instead of tcph->check, giving a false
pass on the hlen + 39 case even if the checksum is left incomplete.

> diff --git a/tools/testing/selftests/net/tuntap_helpers.h b/tools/testing=
/selftests/net/tuntap_helpers.h
> index 6fa213f4d5d17..6aa05e368cb89 100644
> --- a/tools/testing/selftests/net/tuntap_helpers.h
> +++ b/tools/testing/selftests/net/tuntap_helpers.h

[ ... ]

> +static inline int tc_egress_drop_u16(const char *dev, int off, __u16 val)
> +{
> +	char buf[sizeof(struct tc_u32_sel) + sizeof(struct tc_u32_key)] =3D { 0=
 };
> +	struct tc_gact gact =3D { .action =3D TC_ACT_SHOT };
> +	struct tc_u32_sel *sel =3D (void *)buf;

[ ... ]

> +	sel->flags =3D TC_U32_TERMINAL;
> +	sel->nkeys =3D 1;
> +	sel->keys[0].mask =3D htonl(0xffff0000);
> +	sel->keys[0].val =3D htonl((__u32)val << 16);
> +	sel->keys[0].off =3D off;

[Severity: Low]
Can casting the 1-byte-aligned char array buf to struct tc_u32_sel * cause
unaligned accesses when writing sel->keys[0]?

struct tc_u32_sel and struct tc_u32_key require 4-byte alignment, so storing
through sel is undefined behavior under UBSan and can trigger SIGBUS on
strict-alignment architectures.  Using a struct { struct tc_u32_sel sel;
struct tc_u32_key key; } (or _Alignas(struct tc_u32_sel)) would guarantee
alignment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165415.2098=
0-1-zakinko@snowrabbit.org?part=3D15
