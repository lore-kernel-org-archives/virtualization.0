Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851933;
	b=d1QI1gxCSr9rO8RXwgjZuOUmiDPyNBRxyfqyc+DNLWZdodOfuhLN3yA8FxAy854HVSSu
	 KEqiBQnsHd+K47FvEaPgvDRCDWfBUD6u0LCpBPLxS58B8n0TNUINzrNdT4BhriK1uDV6N
	 evsX+qqr35PS7gVU5mB2U5tXxfHimoBsaqIzA+UMBF0CGV9ZSFcDgFHlM5mGidlrUo342
	 IBDdzUKngliGNXnvoWlHhcd42BJlxNdkZOg5EZmguRRr0JciyD+E25fTU48vvrYW4RkD9
	 jg943AkJFKDQhxYSAJ1C3lGNp5OONy9ICKaqYEudGbcUna7E99C2d+BNg/EZ2JCOmtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=apRxLqk8PdJkUT13KNqkYb99Lypd0GZMlAYO6yXXx4o=;
	b=ER2aOVdZ3WIN7COxGzyrJFL2CGj7jGncbNqVt+qqwZBHUPZ7dBbwWC3VtupObp2NJiL9
	 qun7B02Kbc6QLik01r/L6uPQBzs4xFbQxNloKfE4n+7wcB5kv05J6Dbfz6A83Vz/40RLT
	 jWpA8wS12rHMgnTawlcAW9GPrbNSOcVhC52nm3NdCh5qBfjWvgmL76Fyv2gZsWCMyGVg7
	 tLlmJGZO6ogRf5qxm6rTeqowzbpbX6A5PBdnWK7K7EnhYbXObbWVBOYI24ecQe0NwuIMB
	 CwYTIwX7wvWaQ2hr+oEPxSTGrB8mY4qAZ8xwh05WwJe/pZMCol/rbPLqsO2RVZep7tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cW7+2/P4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEF5606A323
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 21:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cW7+2/P4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B46EF1F00936;
	Wed,  9 Dec 2026 21:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851932;
	bh=apRxLqk8PdJkUT13KNqkYb99Lypd0GZMlAYO6yXXx4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cW7+2/P4V8FoCqdT7OkhQXeLSTm4GcAYB/O9y0GXeREQm443q/RdWPTiUK5iG7uF6
	 UEdGd1jAru1UaPGl+nGwMLa1Q07fGsYwW39v9bfB8ijEM67FqVM4/6KbxV+sCMt8dl
	 z8sO/ydqsAfR5NWonVM07Ua0p/Nhd1OeFgIHAz46u1qdYXt9Z/5oJt7zYrj7Nf+G2C
	 yorOf7PEAZTThb9qI2+nw7YAWX6pNW6TJmDGOckZ7/dp1nQTEDiR240fzrGWSSSwfo
	 iKq631C8zXvQs3QX3J8Hd8mh+FRvQMKog4nT8HmobXAnZOuXZN8bvNvwLX4pHykgAW
	 Sx8F+QH11d0fw==
Message-ID: <sashiko-outbox-259754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 2/2] vsock/test: add test for SOCK_STREAM queues
 over INT_MAX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryosuke Iwahashi" <ryosuke@ikotaslabs.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <5de243819ed0eae06d089401198c894ed9d9ae73.1796693971.git.ryosuke@ikotaslabs.com>
References: <cover.1796693971.git.ryosuke@ikotaslabs.com>
 <5de243819ed0eae06d089401198c894ed9d9ae73.1796693971.git.ryosuke@ikotaslabs.com>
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
Date: Wed, 09 Dec 2026 21:32:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vsock/test: test_stream_large_queue() ignores peer_cid, runs
  local loopback
--

commit 96ccb3eab5dc7bfe4832c7c4ca1c003898984851
Author: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>

vsock/test: add test for SOCK_STREAM queues over INT_MAX

This commit adds a vsock_test case that queues more than INT_MAX bytes over
a local AF_VSOCK SOCK_STREAM loopback connection to verify MSG_PEEK and
SIOCINQ saturation around the signed int boundary.

> diff --git a/tools/testing/vsock/vsock_test_large_queue.c b/tools/testing=
/vsock/vsock_test_large_queue.c
> new file mode 100644
> index 0000000000000..593e862727068
> --- /dev/null
> +++ b/tools/testing/vsock/vsock_test_large_queue.c

[ ... ]

> +bool test_stream_large_queue(const struct test_opts *opts)
> +{
> +	if (opts->mode =3D=3D TEST_MODE_CLIENT)
> +		return test_stream_large_queue_client();

[Severity: Medium]
Should test_stream_large_queue() check opts->peer_cid before running the
local loopback test?

Any --mode=3Dclient invocation currently runs test_stream_large_queue_clien=
t()
against VMADDR_CID_LOCAL regardless of --peer-cid.  In
tools/testing/selftests/vsock/vmtest.sh, test_vm_server_host_client() runs
vsock_test --mode=3Dclient on the host with --peer-cid set to the guest VM.

When vmtest.sh tests a newly built guest kernel on an older host kernel with
vsock_loopback loaded and at least 3 GiB of RAM, this exercises the host
kernel instead of the guest and causes false failures even when the guest
kernel is fixed.

Even on an updated host it performs redundant >2 GiB loopback allocations
during host-to-guest runs, while vm_start() boots the VM with default memory
so test_vm_loopback() skips the test inside the guest.

Skipping when opts->peer_cid !=3D VMADDR_CID_LOCAL, or running the test over
the transport selected by opts->peer_cid, would avoid testing the wrong
kernel and transport.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796693971.gi=
t.ryosuke@ikotaslabs.com?part=3D2
