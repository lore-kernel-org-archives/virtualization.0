Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834717;
	b=5dnvJUH15MfF0RUwkD+uDzxUi/YTgY1NxbDm8OqkLFMHH/oe4jtHONad10YSGM9ElBlV
	 fCDWqq6l11EYEEgAM7sndc85jsjRxYZ5k0vBj1S4SKAifp6u7buu9GrT7Dio+dykXxwOu
	 UjMIqsBSg4JPBoZBaZraX1bb+UnhqQujz4P1Nj3b5748amW7xa276G22e7Y5nWT6PfOfl
	 C3dwrOEmaG6Inj/AG9mPmkv2905je7SRf8aoXAR1u4zAAu2vFNK4ZA2zV2QYjtXslg3FI
	 91Xi4eiLsAVpOS9ADtfe4+hQLl1vx91kfdYuAg9SWuueRTJLT5hNnnZw6YzPlkN3tTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=v5HJ4gP8sjVb3qQK4tb4ebPu0Sg9evaA7PyewnCv8GU=;
	b=ABV8688G6uZ87or1TkGhblNwchQSxkehdMzyW2iboxk7qZaxg7618tkIPJQHYqacqdZP
	 UcaM7PlDvpC+hlS/m4JgI/bI4uZQoFfT3a7fanyYP5qbZUnTbO49aAoA9u2B+t98gCxGq
	 1wZT0OOMyj9HVR/oNQtMru7A1CwaZ5ynkqV/pW9tT+ukWK3DAyFoWcpYrJdsMj2PzvuaF
	 4PGXDcr+udo+jxfUY46gQPC9wefe9auLMMnFFsgJvRQDeJzG3VGsUnUHlKZh+r9CLmjNH
	 ZRrNaD6A0lZseGma1Cbj4Tf+NLpa0VLcZ1NHnJBb0ngR2Zey7d5dNiyg++S/aDnVTaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--keiichiw.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bmE61hx2;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F24B606A335
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 16:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F24B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--keiichiw.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bmE61hx2
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4ea2c058e67so1433675b6e.1
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 08:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834715; x=1797439515; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v5HJ4gP8sjVb3qQK4tb4ebPu0Sg9evaA7PyewnCv8GU=;
        b=bmE61hx2EtwkBtHmYqa+3ePWKbd+/I7E26nqt9cYEmaNZp58BTa1XycVVc6tYb4BPU
         KzH/EUFhqW8SfWChSBI1LphSlQ1jqz0XJjrILaelX3iBQDaAr1VvavC5dJ5glJPXfTYb
         fGmf6TSPY0HEt5ITnrAYesi4SeIHL0KPWyS/MORDBydVrUg0VX0GPyCs6lXtsp5AVWcT
         5x7Z7FV97cybMpHu8UZY7F106OkXZwpWz+MEYlMhZxPJwvO+0KcF21vAARg0OFeIBkgJ
         1jxps2J7GDfeYLuMN0/uP5CbdXIjG0wF3MDdjDHTsMstFV9R0Q7Syt26R7kqKmEkNMZT
         ZIyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834715; x=1797439515;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v5HJ4gP8sjVb3qQK4tb4ebPu0Sg9evaA7PyewnCv8GU=;
        b=CDwqfjTBv5ZyCmlKgynC4Etjsrqbpck7DCO13kdTsKw1W4+z3RKMxRUEa9+L+cXcsC
         auewyRxeRLwCJ7uv6oA95OFP822EB076OHAscrdAcHVq0fYYjlVj0kSkEUriISp+f/i/
         qJgIg6jyf6ZwnIMVDcYVouR2aTn2cySXTxD1VAK8vvHZcgJa1k674F4mm7RbKQ9XjRgC
         YhOJVD3X8+Ky4yYVWjYFPt42PpQcMXHwHlIxnTOyJVRPU8fr4+23BO0XeSW+/jyCNKl4
         zbNCgDhggGAZ65Id6n9wYQGoVinksk1Y+Do5l+4mUq3XUF2vdoz8YAttYVAx5pd5LPOK
         K6jw==
X-Forwarded-Encrypted: i=1; AL+hErHd4jCzgOshijrGIRGNfEiOLM90IGuZW5a9Vm97Yk91JyQack2puRtqboJ9DQnCtr8lXYpbNEBbBVx/aWaR9w==@lists.linux.dev
X-Gm-Message-State: APuU4Z9OZVkLuWMby7dbDwa4atiq8chvA/M3T0h8gnbQba7/fx4gOHLV
	vSXVfE+UfCaZLimG9t9p7flpJU/jjIEW5mLXwDLIv+xuf0Ht/jsdpGJRxs/QluXATrKD7MD17L6
	dCOLKE7rr0vZaNQ==
X-Received: from ilbel3-n1.prod.google.com ([2002:a05:6e02:5003:10b0:542:f469:6209])
 (user=keiichiw job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:308b:b0:55b:f88d:6ed4 with SMTP id 5614622812f47-57f93d5dc7dmr2475345b6e.22.1796834715071;
 Wed, 09 Dec 2026 08:45:15 -0800 (PST)
Date: Wed,  9 Dec 2026 10:45:10 -0600
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209164510.4145983-1-keiichiw@google.com>
Subject: [ANNOUNCE] lean-virtio: executable Lean 4 specification for VIRTIO 1.4
From: Keiichi Watanabe <keiichiw@google.com>
To: virtio-dev@lists.linux.dev, virtualization@lists.linux.dev, 
	qemu-devel@nongnu.org
Cc: Joe Hattori <hattorij@google.com>, Jonathan Protzenko <protz@google.com>, 
	Andrew Walbran <qwandor@google.com>, Dmitry Torokhov <dtor@google.com>, Will Deacon <will@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Cornelia Huck <cohuck@redhat.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Jason Wang <jasowang@redhat.com>, 
	Anatol Belski <anbelski@linux.microsoft.com>, Dylan Reid <dgreid@gmail.com>, 
	Daniel Verkamp <drv@meta.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi everyone,

We are announcing lean-virtio [1], an open-source, executable Lean 4
specification of OASIS VIRTIO 1.4 CS01. It currently covers
Split/Packed virtqueues, Modern PCI/MMIO transports, and
Console/Entropy devices, and we plan to expand coverage going forward.
We also publish a side-by-side HTML viewer [2] mapping the OASIS text
to Lean (no Lean installation required):

Repo:   https://github.com/google/lean-virtio
Viewer: https://google.github.io/lean-virtio/

We see three main benefits to this approach:

1. Improving spec clarity and correctness through formalization
   Formalizing the OASIS text in Lean surfaced 26 ambiguities,
   omissions, and spec bugs [3] -- for example, a missing read barrier
   in the Split used-ring consumer pseudocode (=C2=A72.7.8.3 / =C2=A72.7.14=
). We
   are happy to discuss them here and also plan to upstream
   clarification proposals to virtio-comment@. Proving theorems and
   witnesses over the formalization further shows that, at the spec
   level, the rules are mutually consistent once those issues are
   resolved.

2. Formal verification of implementations (WIP)
   Using Aeneas [4] to translate Rust to Lean 4, we are verifying both
   a guest driver (virtio-drivers [5]) and a VMM (crosvm [6]). Beyond
   spec conformance, we aim to prove safety under adversarial peers:
   e.g., that a VMM stays safe against a malicious guest (such as
   panic-freedom and termination, depending on the VMM and verifier),
   as well as driver safety under an untrusted host.

3. Using the spec as an executable oracle
   Because the Lean spec is executable, it compiles into a standalone
   oracle for differential testing. The repo includes a lightweight C99
   trace recorder and offline auditor (with a QEMU walkthrough [7], and
   no Lean linkage in the VMM/device under test). While existing
   fuzzing mostly targets crashes, this also catches subtler spec
   violations. It complements frameworks like virtio-villain [8];
   running its in-scope tests against lean-virtio helped cross-validate
   both the spec and a few edge-case test assumptions.

We have also run preliminary tests against several open-source VMMs and
guest drivers. We have started reporting the issues we found and will
continue reporting the rest to each project as we go.

Feedback is very welcome!

Best regards,
Keiichi Watanabe and Joe Hattori

[1] https://github.com/google/lean-virtio
[2] https://google.github.io/lean-virtio/
[3] https://google.github.io/lean-virtio/?view=3Dambs
[4] https://github.com/AeneasVerif/aeneas
[5] https://github.com/rcore-os/virtio-drivers
[6] https://github.com/google/crosvm
[7] https://github.com/google/lean-virtio/blob/main/conformance/auditor/QEM=
U_GUIDE.md
[8] https://github.com/weltling/virtio-villain
