Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663291;
	b=2hIojLjlZZZ5w9JaR2h5QZOZyDHhaMJYkyAxahQsgBcSyI8jKed5JIm3zQX5/3HU2dgn
	 wF15O/tfMkNialmEjcWYkakTjV0hFAQyBt/nx8Rsf25uQ2YJ5Nhz0hmNgobcV6VEKNdJ2
	 WvH0D1HBZT1x/7qzmxeO8J/xKwnugMtUgL4zBabNpxz1h5f07GUP7BoDBrUgzT6X+/H98
	 e44VuYRhGm5DMzD/BAK8eQVVqdC3yX0QXF1EcpdjM57sSzykD35Js9CemiKbSZt4TXYNu
	 eMSvAsJoIvDMh6gNY/NN0kb5L+Vle2izOjujWuK5CFbK7S91/LYf4GXrR5dVPw1ENZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663291;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HzR0wGdmi2ECR/uf3dm3n5rbKr95jWuKasKEZSKHN74=;
	b=P/B6TLT1YEE9nXzkv3W2f0sUqXRzQjVsb/eSU9PDB6YhW3fHv+WvwvQiPdB/4zcnTrA/
	 qYl6ZzGBrn4IgskmPn0FRiErk00iXFtgwLxajXnM/o9B08HJnPWU4mf1ijg6Q8h0K2WGZ
	 Lj07Xqlbwhnj3hfVEnMJBSO4tC/N2rM4K6LCSg9Yqi5nWuPtT7bXsQ1CRZo4G9zhaaCe+
	 pKXwiOXtW88Goln6nImrZln/r9BmQe3Al02/SK8bt9GsQrdxulmyHufiSLszzpLxSJzM4
	 U8uYFJuSM2F9xbUijgblWik1AtQ3G2cFM1O31Cu9hjG7ZMc6nbbeRZVUoJjAK1o0guA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qfu2peAX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47364606A31F;
	Wed, 30 Dec 2026 20:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qfu2peAX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15DFE1F000DA;
	Wed, 30 Dec 2026 20:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663290;
	bh=HzR0wGdmi2ECR/uf3dm3n5rbKr95jWuKasKEZSKHN74=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Qfu2peAXB4AOtv9xsVwW4hNG64os/DiPSoeJYf3NS40AeQ8DsDnCaUuIfLmUamMu6
	 f7NaenDiOe1/dhwQ+AAK454ukLSHaJ53OOqCafMSreopajQYvcfVwC5fdN8fMixY7H
	 k8KQUNDdvpWdsGe2QbOvqmw1nNtU7R4e3esHeshEYNntrwEy2uUUSb1Jl4TYaV11hU
	 Tjgi9RV5RjB2oEzmPoDL2n91dtSRLEA/KKra4cVQ0eA3U9ZCVJTin+9lgYUiuBa+iB
	 PK3v72RD8G4ZNquXFc2NZy91oLpgIqJEs4f+ChangC8PlDjEpOUHpTX9rW+TZAdpAD
	 MzWUAXiaA0gGQ==
Subject: Re: [PATCH v2 net] selftests: virtio_net: fail on MAC assignment type
 read errors
From: netdev-bot+sashiko@kernel.org
To: harshit.m.mogalapalli@oracle.com
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 jiri@resnulli.us, petrm@nvidia.com, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, linux-kselftest@vger.kernel.org
Date: Wed, 30 Dec 2026 20:41:29 +0000
Message-ID: <179866328965.2435140.129966516860999937@kernel.org>
In-Reply-To: <20261228053828.1970602-1-harshit.m.mogalapalli@oracle.com>
References: <20261228053828.1970602-1-harshit.m.mogalapalli@oracle.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The filtered checks in f_mac_test() (basic_features.sh lines
  76-79) accept addr_assign_type 3 (NET_ADDR_SET) as evidence that…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but f_mac_test()
  in tools/testing/selftests/drivers/net/virtio_net/basic_features.sh…
- [Medium] This problem wasn't introduced by this patch, but f_mac_test()
  never waits for udev to finish processing the rebound devices.

--

selftests: virtio_net: fail on MAC assignment type read errors

This commit changes the filtered F_MAC check in f_mac_test() so that a
failure to read addr_assign_type is no longer treated as success. It now
requires a whole-line match for NET_ADDR_RANDOM (1) or NET_ADDR_SET (3), the
latter because userspace can replace the random MAC after the rebind.

> diff --git a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
> index cf8cf816ed48c..e74aa056908db 100755
> --- a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
> +++ b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
> @@ -72,10 +72,11 @@ f_mac_test()
>  	virtio_filter_feature_add $h2 $VIRTIO_NET_F_MAC
>  	setup_prepare

[Severity: Medium]
This isn't a bug introduced by this patch, but should the second feature
guard earlier in f_mac_test() be checking $h2 instead of $h1?

tools/testing/selftests/drivers/net/virtio_net/basic_features.sh:f_mac_test() {
    ...
	virtio_feature_present $h1 $VIRTIO_NET_F_MAC
	if [ $? -ne 0 ]; then
		log_test_skip "$test_name" "Device $h2 is missing feature $VIRTIO_NET_F_MAC."
		return 0
	fi
    ...
}

virtio_feature_present() only looks at the device passed as its first
argument, so $h2 is never examined.

If only $h2 lacks VIRTIO_NET_F_MAC, virtnet_probe() calls
eth_hw_addr_random() for it and addr_assign_type is 1. The unfiltered
baseline check then reports a failure where a skip was intended:

	grep -q 0 /sys/class/net/$h2/addr_assign_type
	check_err $? "Permanent address assign type for $h2 is not set"

Would passing $h2 to the second virtio_feature_present() call fix this?

>  
> -	grep -q 0 /sys/class/net/$h1/addr_assign_type
> -	check_fail $? "Permanent address assign type for $h1 is set when F_MAC feature is filtered"
> -	grep -q 0 /sys/class/net/$h2/addr_assign_type
> -	check_fail $? "Permanent address assign type for $h2 is set when F_MAC feature is filtered"
> +	# Userspace may replace the random MAC after the device is rebound.
> +	grep -Eqx '1|3' /sys/class/net/$h1/addr_assign_type
> +	check_err $? "Expected a random or userspace-set MAC address on $h1 after filtering F_MAC"
> +	grep -Eqx '1|3' /sys/class/net/$h2/addr_assign_type
> +	check_err $? "Expected a random or userspace-set MAC address on $h2 after filtering F_MAC"

[Severity: Medium]
Can these two checks in f_mac_test() pass when VIRTIO_NET_F_MAC was not
actually filtered out?

netif_set_mac_address() sets the type on every successful MAC change,
whatever the previous type was:

net/core/dev.c:netif_set_mac_address() {
    ...
	dev->addr_assign_type = NET_ADDR_SET;
    ...
}

So a value of 3 doesn't show whether the earlier MAC was random or permanent.

If the filter had no effect, virtnet_probe() would take the F_MAC branch and
leave the type at 0. A userspace MAC change between the rebind and this read
would then turn it into 3, and the test would still pass. This depends on
timing, since a MAC change before the unfiltered baseline read would already
fail the test there.

The previous grep for 0 with check_fail also passed on 3, so this isn't lost
coverage.

The virtio device's sysfs features bitstring reports the negotiated features
directly. Could the test also assert that bit 5 (VIRTIO_NET_F_MAC) is 0 after
the rebind, and keep the addr_assign_type check alongside it?

>  
>  	ping_do $h1 $H2_IPV4
>  	check_err $? "Ping failed"

[Severity: Medium]
This is a pre-existing issue, but can this ping in f_mac_test() fail
intermittently if userspace replaces the MAC on $h2 while it is running?

The addr_assign_type check above now tolerates an asynchronous MAC change,
but nothing waits for udev to finish with the rebound devices.
setup_prepare() only waits for the interface names to appear:

	virtio_device_rebind $h1
	virtio_device_rebind $h2
	wait_for_dev $h1
	wait_for_dev $h2

If the MAC on $h2 changes after $h1 has resolved it via ARP and before the
ping completes, $h1 can keep sending to the old address:

arp_netdev_event()
   NETDEV_CHANGEADDR: neigh_changeaddr() flushes entries only on the
   device whose MAC changed

inetdev_event()
   NETDEV_CHANGEADDR: no gratuitous ARP unless arp_notify is enabled

The test would then report "Ping failed" without a kernel defect.

Would running udevadm settle after the rebind in setup_prepare() close this
window for udev-driven changes?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228053828.1970602-1-harshit.m.mogalapalli%40oracle.com
